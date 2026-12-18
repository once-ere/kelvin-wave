//! Write a silent AV1 movie using only Rust. WebM stores encoded pictures in
//! timestamped blocks. Eight seconds fit comfortably in one cluster.
use rav1e::prelude::*;
use resvg::tiny_skia::Pixmap;

pub const FRAMES: usize = 96;
const FPS: usize = 12;

// Each WebM element carries a variable-length size. Reserve the all-ones
// pattern (unknown length), even for very short elements.
fn element(id: u32, payload: &[u8]) -> Vec<u8> {
    let mut bytes = id.to_be_bytes()[(id.leading_zeros() / 8) as usize..].to_vec();
    let n = payload.len() as u64;
    let len = (1..=8).find(|k| n < (1_u64 << (7 * k)) - 1).unwrap();
    bytes.extend_from_slice(&(n | (1u64 << (7 * len))).to_be_bytes()[8 - len..]);
    bytes.extend_from_slice(payload);
    bytes
}

fn container(config: &[u8], blocks: Vec<u8>, width: u16, height: u16) -> Vec<u8> {
    let header = element(
        0x1A45DFA3,
        &[
            element(0x4286, &[1]),
            element(0x42F7, &[1]),
            element(0x42F2, &[4]),
            element(0x42F3, &[8]),
            element(0x4282, b"webm"),
            element(0x4287, &[4]),
            element(0x4285, &[2]),
        ]
        .concat(),
    );
    // One tick is a millisecond. Round absolute times so fractional
    // milliseconds never accumulate over successive frames.
    let duration = 1000. * FRAMES as f64 / FPS as f64;
    let info = element(
        0x1549A966,
        &[
            element(0x2AD7B1, &1_000_000_u32.to_be_bytes()),
            element(0x4489, &duration.to_be_bytes()),
            element(0x4D80, b"kelvin-wave"),
            element(0x5741, b"rav1e"),
        ]
        .concat(),
    );
    let video = element(
        0xE0,
        &[
            element(0xB0, &width.to_be_bytes()),
            element(0xBA, &height.to_be_bytes()),
        ]
        .concat(),
    );
    let track = element(
        0xAE,
        &[
            element(0xD7, &[1]),
            element(0x73C5, &[1]),
            element(0x83, &[1]),
            element(0x86, b"V_AV1"),
            element(0x63A2, config),
            element(0x23E383, &(1_000_000_000u32 / FPS as u32).to_be_bytes()),
            video,
        ]
        .concat(),
    );
    let segment = element(
        0x18538067,
        &[
            info,
            element(0x1654AE6B, &track),
            element(0x1F43B675, &blocks),
        ]
        .concat(),
    );
    [header, segment].concat()
}

// Convert the opaque drawing to limited-range luma and two colour
// differences. Each pair of colour samples represents a 2 by 2 square.
fn picture(ctx: &Context<u8>, pix: &Pixmap) -> Frame<u8> {
    let w = pix.width() as usize;
    let h = pix.height() as usize;
    let mut out = ctx.new_frame();
    let stride = out.planes.each_ref().map(|p| p.cfg.stride);
    let rgb = pix.data();
    let sample = |x: f64| x.round().clamp(0., 255.) as u8;
    for j in (0..h).step_by(2) {
        for i in (0..w).step_by(2) {
            let (mut cb, mut cr) = (0., 0.);
            for y in j..j + 2 {
                for x in i..i + 2 {
                    let k = 4 * (y * w + x);
                    let (r, g, b) = (rgb[k] as f64, rgb[k + 1] as f64, rgb[k + 2] as f64);
                    out.planes[0].data_origin_mut()[y * stride[0] + x] =
                        sample(16. + 0.257 * r + 0.504 * g + 0.098 * b);
                    cb += -0.148 * r - 0.291 * g + 0.439 * b;
                    cr += 0.439 * r - 0.368 * g - 0.071 * b;
                }
            }
            out.planes[1].data_origin_mut()[j / 2 * stride[1] + i / 2] = sample(128. + cb / 4.);
            out.planes[2].data_origin_mut()[j / 2 * stride[1] + i / 2] = sample(128. + cr / 4.);
        }
    }
    out
}

pub fn encode(mut draw: impl FnMut(usize) -> Pixmap) -> Vec<u8> {
    let first = draw(0);
    let (width, height) = (first.width() as usize, first.height() as usize);
    let cfg = EncoderConfig {
        width,
        height,
        low_latency: true,
        quantizer: 65,
        time_base: Rational::new(1, FPS as u64),
        chroma_sampling: ChromaSampling::Cs420,
        ..EncoderConfig::with_speed_preset(10)
    };
    let mut ctx: Context<u8> = Config::new()
        .with_encoder_config(cfg)
        .with_threads(2)
        .new_context()
        .unwrap();
    let codec = ctx.container_sequence_header();
    let mut blocks = element(0xE7, &[0]);
    let mut count = 0;
    for i in 0..=FRAMES {
        if i == FRAMES {
            ctx.flush();
        } else {
            let frame = if i == 0 {
                picture(&ctx, &first)
            } else {
                picture(&ctx, &draw(i))
            };
            ctx.send_frame(frame).unwrap();
        }
        loop {
            match ctx.receive_packet() {
                Ok(packet) => {
                    assert_eq!(packet.input_frameno as usize, count);
                    let ms = ((count * 1000 + FPS / 2) / FPS) as i16;
                    let mut block = vec![0x81];
                    block.extend_from_slice(&ms.to_be_bytes());
                    block.push(if packet.frame_type == FrameType::KEY {
                        128
                    } else {
                        0
                    });
                    block.extend(packet.data);
                    blocks.extend(element(0xA3, &block));
                    count += 1;
                }
                Err(EncoderStatus::Encoded) => continue,
                Err(EncoderStatus::NeedMoreData | EncoderStatus::LimitReached) => break,
                Err(err) => panic!("AV1 encoding failed {err:?}"),
            }
        }
    }
    assert_eq!(count, FRAMES);
    container(&codec, blocks, width as u16, height as u16)
}
