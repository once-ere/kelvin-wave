//! Compare two analytical solutions on the same position, ordinate and time
//! scales. The moving profiles complement the original two-dimensional maps.
//! Each project supplies its own equations and names the quantities and units.
use super::{INK, RED, TEAL, axis_value, label, plot_options, raster, tick};
use crate::video::{self, FRAMES};
use resvg::{tiny_skia::Pixmap, usvg};
use std::{
    fmt::Write,
    fs,
    io::Read,
    path::Path,
    process::{Command, Stdio},
};

pub struct Profiles {
    pub title: &'static str,
    pub cases: [&'static str; 2],
    pub distance: (&'static str, f64, f64),
    pub ordinate: (&'static str, f64, f64),
    /// Printed unit and elapsed model time in the last frame.
    pub time: (&'static str, f64),
    /// Position and time use the printed units. Return the two ordinates.
    pub values: fn(f64, f64) -> [f64; 2],
}

// Both curves have their own labelled axis so that even coincident curves
// stay visible. The still image is an actual instant, 38/95 of the run.
const STILL: usize = 38;
const TOP: [usize; 2] = [133, 341];
const LEFT: usize = 122;
const WIDTH: usize = 816;
const HEIGHT: usize = 134;
const INTERVALS: usize = 480;

impl Profiles {
    fn instant(&self, i: usize) -> f64 {
        self.time.1 * i as f64 / (FRAMES - 1) as f64
    }
    fn row(&self, panel: usize, value: f64) -> f64 {
        let fraction = (value - self.ordinate.1) / (self.ordinate.2 - self.ordinate.1);
        assert!(
            (-1e-12..=1.000000000001).contains(&fraction),
            "profile outside plot"
        );
        TOP[panel] as f64 + HEIGHT as f64 * (1. - fraction)
    }
    fn picture(&self, opt: &usvg::Options, i: usize) -> Pixmap {
        let time = self.instant(i);
        let mut svg = String::from(
            "<svg xmlns='http://www.w3.org/2000/svg' width='1000' height='560' font-family='sans-serif'><rect width='1000' height='560' fill='#faf9f4'/>",
        );
        label(
            &mut svg,
            45,
            36,
            ("start", 16, TEAL),
            "KELVIN WAVES     /     TWO SOLUTIONS",
        );
        label(&mut svg, 45, 73, ("start", 29, INK), self.title);
        label(
            &mut svg,
            941,
            38,
            ("end", 21, INK),
            &format!("t = {} {}", tick(time), self.time.0),
        );
        label(&mut svg, 530, 541, ("middle", 20, INK), self.distance.0);
        svg.push_str("<g transform='translate(28 302) rotate(-90)'>");
        label(&mut svg, 0, 0, ("middle", 19, INK), self.ordinate.0);
        svg.push_str("</g>");
        for (panel, top) in TOP.into_iter().enumerate() {
            let ink = [TEAL, RED][panel];
            label(
                &mut svg,
                LEFT,
                top - 15,
                ("start", 20, ink),
                self.cases[panel],
            );
            write!(
                svg,
                "<rect x='{LEFT}' y='{top}' width='{WIDTH}' height='{HEIGHT}' fill='#fff'/>"
            )
            .unwrap();
            for j in 0..=6 {
                let x = LEFT + WIDTH * j / 6;
                write!(svg, "<path d='M{x} {top}v{HEIGHT}' stroke='#dce4e4'/>").unwrap();
                if panel == 1 {
                    label(
                        &mut svg,
                        x,
                        502,
                        ("middle", 17, INK),
                        &tick(axis_value(self.distance, j as f64 / 6.)),
                    );
                }
            }
            for j in 0..=2 {
                let y = top + HEIGHT * (2 - j) / 2;
                let v = axis_value(self.ordinate, j as f64 / 2.);
                let line = if v.abs() < 1e-12 {
                    "#8a9fa7"
                } else {
                    "#dce4e4"
                };
                write!(svg, "<path d='M{LEFT} {y}h{WIDTH}' stroke='{line}'/>").unwrap();
                label(&mut svg, 106, y + 6, ("end", 16, INK), &tick(v));
            }
            let mut path = String::new();
            for sample in 0..=INTERVALS {
                let f = sample as f64 / INTERVALS as f64;
                let x = LEFT as f64 + WIDTH as f64 * f;
                let y = self.row(
                    panel,
                    (self.values)(axis_value(self.distance, f), time)[panel],
                );
                let command = if sample == 0 { 'M' } else { 'L' };
                write!(path, "{command}{x:.2} {y:.2} ").unwrap();
            }
            write!(svg,"<path d='{path}' stroke='{ink}' fill='none' stroke-width='4' stroke-linejoin='round'/>").unwrap();
        }
        raster(svg, opt)
    }

    pub(crate) fn render(&self, root: &Path) {
        let opt = plot_options();
        // These original vector drawings live alongside each study's source.
        // Raster copies avoid browser differences in SVG support in notebooks.
        for name in ["geometry", "balance"] {
            let svg = fs::read_to_string(root.join(format!("src/{name}.svg"))).unwrap();
            let body = svg
                .trim_end()
                .strip_suffix("</svg>")
                .expect("complete drawing");
            raster(body.to_owned(), &opt)
                .save_png(root.join(format!("figures/{name}.png")))
                .unwrap();
        }
        self.picture(&opt, STILL)
            .save_png(root.join("graphs/profiles.png"))
            .unwrap();
        let mut table = String::from("frame,model_time,position,upper_panel,lower_panel\n");
        for i in 0..FRAMES {
            let time = self.instant(i);
            // Save every tenth plotted point, including both endpoints.
            for j in (0..=INTERVALS).step_by(10) {
                let x = axis_value(self.distance, j as f64 / INTERVALS as f64);
                let [a, b] = (self.values)(x, time);
                writeln!(table, "{i},{time:.12e},{x:.12e},{a:.12e},{b:.12e}").unwrap();
            }
        }
        fs::write(root.join("calculations/profiles.csv"), table).unwrap();
        fs::write(
            root.join("videos/profiles.webm"),
            video::encode(|i| self.picture(&opt, i)),
        )
        .unwrap();
    }

    // Inspect a neighbourhood to allow for raster rounding, chroma
    // subsampling and compression. Sample between the plotted vertices.
    fn check_traces(&self, i: usize, rgb: &[u8]) -> [usize; 2] {
        let mut hits = [0; 2];
        for j in 0..INTERVALS {
            let f = (j as f64 + 0.5) / INTERVALS as f64;
            let col = LEFT + (f * WIDTH as f64).round() as usize;
            let values = (self.values)(axis_value(self.distance, f), self.instant(i));
            for (panel, v) in values.into_iter().enumerate() {
                let row = self.row(panel, v).round() as usize;
                let present = (row - 4..=row + 4).any(|y| {
                    (col - 3..=col + 3).any(|x| {
                        let n = 3 * (1000 * y + x);
                        let (r, g, b) = (rgb[n] as i32, rgb[n + 1] as i32, rgb[n + 2] as i32);
                        if panel == 0 {
                            g > r + 40 && b > r + 40
                        } else {
                            r > g + 48 && r > b + 48
                        }
                    })
                });
                hits[panel] += usize::from(present);
            }
        }
        assert!(
            hits.iter().all(|&count| count >= 475),
            "motion mismatch at frame {i}: {hits:?}"
        );
        hits
    }

    pub(crate) fn verify(&self) {
        let still = Pixmap::load_png("graphs/profiles.png").unwrap();
        assert_eq!((still.width(), still.height()), (1000, 560));
        let pixels: Vec<_> = still
            .data()
            .as_chunks::<4>()
            .0
            .iter()
            .flat_map(|p| [p[0], p[1], p[2]])
            .collect();
        let hits = self.check_traces(STILL, &pixels);
        let mut decoder = Command::new("ffmpeg")
            .args([
                "-v",
                "error",
                "-xerror",
                "-i",
                "videos/profiles.webm",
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
            .expect("install FFmpeg for video verification");
        let mut stream = decoder.stdout.take().unwrap();
        let mut buf = vec![0u8; 1000 * 560 * 3];
        let mut minimum = [INTERVALS; 2];
        let mut previous = vec![0u8; buf.len()];
        for i in 0..FRAMES {
            stream
                .read_exact(&mut buf)
                .expect("missing comparison frame");
            let counts = self.check_traces(i, &buf);
            for (panel, &top) in TOP.iter().enumerate() {
                minimum[panel] = minimum[panel].min(counts[panel]);
                let rows = top * 3000..(top + HEIGHT) * 3000;
                assert!(
                    buf[rows.clone()] != previous[rows],
                    "stationary panel at frame {i}"
                );
            }
            std::mem::swap(&mut buf, &mut previous);
        }
        assert_eq!(stream.read(&mut [0u8]).unwrap(), 0);
        assert!(decoder.wait().unwrap().success());
        println!(
            "Profile samples out of 480 per curve: still {hits:?}, minima across {FRAMES} frames {minimum:?}"
        );
    }
}
