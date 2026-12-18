//! Read the delivered images back as pixels and check them against the
//! models. FFmpeg's only job here is decoding the existing AV1 bitstream.
use super::{Graph, HEIGHT, LEFT, Map, TOP, WIDTH, axis_value, colour};
use resvg::tiny_skia::Pixmap;
use std::{
    io::Read,
    process::{Command, Stdio},
};

fn check_graph(g: &Graph) {
    let image = Pixmap::load_png("graphs/comparison.png").unwrap();
    assert_eq!((image.width(), image.height()), (1000, 560));
    let mut hits = [0usize; 2];
    for i in 0..=480 {
        let fraction = i as f64 / 480.;
        let x = axis_value(g.axes.x, fraction);
        let values = (g.curves)(x);
        for j in 0..2 {
            let relative = (values[j] - g.axes.y.1) / (g.axes.y.2 - g.axes.y.1);
            assert!((0.0..=1.).contains(&relative));
            let col = LEFT as i32 + (fraction * WIDTH as f64).round() as i32;
            let row = TOP as i32 + ((1. - relative) * HEIGHT as f64).round() as i32;
            // The second series has a six-pixel gap between dashes. A small
            // neighbourhood also allows for antialiasing and intersections.
            let found = (row - 5..=row + 5).any(|y| {
                (col - 5..=col + 5).any(|x| {
                    let p = image.pixel(x as u32, y as u32).unwrap();
                    if j == 0 {
                        p.red() < 45 && p.green() > 85 && p.blue() > 95
                    } else {
                        p.red() > 155 && p.green() < 100 && p.blue() < 85
                    }
                })
            });
            hits[j] += usize::from(found);
        }
    }
    println!("Graph samples near the correct line colours: {hits:?} out of 481 per curve");
    // At some intersections a dash can cover the solid curve completely.
    assert!(hits.iter().all(|count| *count >= 475));
}

fn check_field(m: &Map) {
    let image = Pixmap::load_png("figures/field.png").unwrap();
    assert_eq!((image.width(), image.height()), (1000, 560));
    let mut decoder = Command::new("ffmpeg")
        .args([
            "-v",
            "error",
            "-xerror",
            "-i",
            "videos/wave.webm",
            "-map",
            "0:v:0",
            "-fps_mode",
            "passthrough",
            "-pix_fmt",
            "rgb24",
            "-f",
            "rawvideo",
            "pipe:1",
        ])
        .stdout(Stdio::piped())
        .spawn()
        .expect("install FFmpeg for the optional media audit");
    let mut stream = decoder.stdout.take().unwrap();
    let mut bytes = vec![0u8; 1000 * 560 * 3];
    let mut worst = 0f64;
    let mut previous = Vec::new();
    for i in 0..crate::video::FRAMES {
        stream.read_exact(&mut bytes).expect("missing video frame");
        let t = m.time.1 * i as f64 / (crate::video::FRAMES - 1) as f64;
        let mut error = 0u64;
        let mut samples = Vec::new();
        // Use actual pixel centres, omitting the chart border and labels.
        // Check every fourth pixel on both axes for every decoded frame.
        for row in (2..HEIGHT - 2).step_by(4) {
            let y = axis_value(m.axes.y, 1. - row as f64 / (HEIGHT - 1) as f64);
            for col in (2..WIDTH - 2).step_by(4) {
                let x = axis_value(m.axes.x, col as f64 / (WIDTH - 1) as f64);
                let expected = colour((m.field)(x, y, t) / m.limit);
                let offset = ((TOP + row) * 1000 + LEFT + col) * 3;
                let rgb = &bytes[offset..offset + 3];
                if i == 0 {
                    let px = image
                        .pixel((LEFT + col) as u32, (TOP + row) as u32)
                        .unwrap();
                    assert_eq!([px.red(), px.green(), px.blue()], expected[0..3]);
                }
                for channel in 0..3 {
                    error += rgb[channel].abs_diff(expected[channel]) as u64;
                }
                samples.extend_from_slice(rgb);
            }
        }
        assert!(
            samples != previous,
            "identical consecutive fields at frame {i}"
        );
        let mean = error as f64 / samples.len() as f64;
        worst = worst.max(mean);
        previous = samples;
    }
    assert_eq!(
        stream.read(&mut [0u8]).unwrap(),
        0,
        "unexpected extra frame"
    );
    assert!(decoder.wait().unwrap().success());
    println!(
        "Exact initial figure, {} frames, {} sites per frame, worst mean absolute channel error {worst:.4} / 255",
        crate::video::FRAMES,
        previous.len() / 3
    );
    // YUV conversion and lossy encoding change individual colour values.
    assert!(
        worst < 5.,
        "mean absolute channel error exceeds the five-level tolerance"
    );
}

pub fn verify(g: &Graph, m: &Map) {
    check_graph(g);
    check_field(m);
}
