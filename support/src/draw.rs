//! Draw both static and moving plots from the same dimensional functions.
//! Every horizontal and vertical coordinate passed to a model is in the
//! physical or dimensionless units printed on the corresponding axis.
pub mod audit;
pub mod profiles;
use resvg::{
    tiny_skia::{Pixmap, Transform},
    usvg,
};
use std::{fmt::Write, fs, path::Path};

pub struct Axes {
    pub title: &'static str,
    pub x: (&'static str, f64, f64),
    pub y: (&'static str, f64, f64),
}
pub struct Graph {
    pub axes: Axes,
    pub keys: [&'static str; 2],
    pub curves: fn(f64) -> [f64; 2],
}
pub struct Map {
    pub axes: Axes,
    pub unit: &'static str,
    pub limit: f64,
    pub time: (&'static str, f64),
    pub field: fn(f64, f64, f64) -> f64,
}

const INK: &str = "#123449";
const TEAL: &str = "#006f77";
const RED: &str = "#b64027";
const LEFT: usize = 112;
const TOP: usize = 145;
const WIDTH: usize = 832;
const HEIGHT: usize = 328;

fn label(s: &mut String, x: usize, y: usize, style: (&str, usize, &str), txt: &str) {
    let (anchor, size, color) = style;
    write!(s,"<text x='{x}' y='{y}' text-anchor='{anchor}' font-size='{size}' fill='{color}'>{txt}</text>").unwrap();
}

fn tick(a: f64) -> String {
    let v = format!("{a:.3}");
    v.trim_end_matches('0').trim_end_matches('.').to_owned()
}

fn axis_value(axis: (&str, f64, f64), frac: f64) -> f64 {
    axis.1 + (axis.2 - axis.1) * frac
}

fn canvas(axes: &Axes, kind: &str, grid: bool) -> String {
    let mut s = String::from(
        "<svg xmlns='http://www.w3.org/2000/svg' width='1000' height='560' font-family='sans-serif'><rect width='1000' height='560' fill='#faf9f4'/><rect x='36' y='26' width='6' height='52' fill='#008080'/>",
    );
    label(&mut s, 58, 41, ("start", 16, TEAL), kind);
    label(&mut s, 57, 78, ("start", 31, INK), axes.title);
    label(&mut s, 528, 541, ("middle", 21, INK), axes.x.0);
    s.push_str("<g transform='translate(30 309) rotate(-90)'>");
    label(&mut s, 0, 0, ("middle", 21, INK), axes.y.0);
    s.push_str("</g>");
    for i in 0..=8 {
        let x = LEFT + i * WIDTH / 8;
        label(
            &mut s,
            x,
            501,
            ("middle", 18, INK),
            &tick(axis_value(axes.x, i as f64 / 8.)),
        );
        if grid {
            write!(s, "<path d='M{x} 145v328' stroke='#d3dfdf'/>").unwrap();
        }
    }
    for i in 0..=4 {
        let y = TOP + HEIGHT - i * HEIGHT / 4;
        label(
            &mut s,
            99,
            y + 6,
            ("end", 18, INK),
            &tick(axis_value(axes.y, i as f64 / 4.)),
        );
        if grid {
            write!(s, "<path d='M112 {y}h832' stroke='#c4d2d4'/>").unwrap();
        }
    }
    s.push_str("<path d='M112 145v328h832' fill='none' stroke='#547381' stroke-width='2'/>");
    s
}

fn raster(mut svg: String, opt: &usvg::Options) -> Pixmap {
    svg.push_str("</svg>");
    let tree = usvg::Tree::from_str(&svg, opt).expect("valid plot markup");
    let mut pix = Pixmap::new(1000, 560).unwrap();
    resvg::render(&tree, Transform::identity(), &mut pix.as_mut());
    pix
}

fn graph_image(g: &Graph, opt: &usvg::Options, root: &Path) {
    let mut s = canvas(&g.axes, "KELVIN WAVES     /     COMPARISON", true);
    let mut paths = [String::new(), String::new()];
    let mut csv = format!("{},{},{}\n", g.axes.x.0, g.keys[0], g.keys[1]);
    for i in 0..=480 {
        let f = i as f64 / 480.;
        let x = axis_value(g.axes.x, f);
        let values = (g.curves)(x);
        writeln!(csv, "{x:.10e},{:.10e},{:.10e}", values[0], values[1]).unwrap();
        for j in 0..2 {
            let q = (values[j] - g.axes.y.1) / (g.axes.y.2 - g.axes.y.1);
            assert!(
                (-1e-8..=1.00000001).contains(&q),
                "outside graph at {x} {:?}",
                values
            );
            let (px, py) = (
                LEFT as f64 + f * WIDTH as f64,
                TOP as f64 + (1. - q) * HEIGHT as f64,
            );
            write!(
                paths[j],
                "{} {px:.2} {py:.2} ",
                if i == 0 { "M" } else { "L" }
            )
            .unwrap();
        }
    }
    for (j, color) in [TEAL, RED].iter().enumerate() {
        let dash = if j == 0 {
            ""
        } else {
            "stroke-dasharray='11 6'"
        };
        let x = 112 + 410 * j;
        write!(
            s,
            "<path d='M{x} 112h50 {}' stroke='{color}' stroke-width='4' {dash} fill='none'/>",
            paths[j]
        )
        .unwrap();
        label(&mut s, x + 62, 119, ("start", 20, INK), g.keys[j]);
    }
    fs::write(root.join("calculations/graph.csv"), csv).unwrap();
    raster(s, opt)
        .save_png(root.join("graphs/comparison.png"))
        .unwrap();
}

// Equal magnitudes on opposite sides of zero have different hues. The
// scale stays fixed throughout a movie, including at small amplitudes.
fn colour(q: f64) -> [u8; 4] {
    assert!(q.abs() <= 1.0000001, "field exceeds legend {q}");
    let end = if q < 0. {
        [10., 75., 123.]
    } else {
        [189., 54., 19.]
    };
    let [r, g, b] = std::array::from_fn(|i| {
        let mid = [248., 246., 230.][i];
        (mid + (end[i] - mid) * q.abs()).round() as u8
    });
    [r, g, b, 255]
}

fn frame(m: &Map, opt: &usvg::Options, t: f64, mut csv: Option<&mut String>) -> Pixmap {
    let mut s = canvas(&m.axes, "KELVIN WAVES     /     FIELD", false);
    label(&mut s, 112, 118, ("start", 20, INK), m.unit);
    label(&mut s, 480, 118, ("end", 18, INK), &tick(-m.limit));
    label(&mut s, 711, 118, ("start", 18, INK), &tick(m.limit));
    label(
        &mut s,
        944,
        118,
        ("end", 20, TEAL),
        &format!("{} {}", tick(t), m.time.0),
    );
    let mut p = raster(s, opt);
    let pixels = p.data_mut();
    let mut set = |x, y, q| {
        let i: usize = 4 * (y * 1000usize + x);
        pixels[i..i + 4].copy_from_slice(&colour(q));
    };
    for j in 0..16 {
        for i in 0..210 {
            set(i + 490, j + 102, i as f64 / 209. * 2. - 1.);
        }
    }
    for j in 0..HEIGHT {
        let y = axis_value(m.axes.y, j as f64 / (HEIGHT - 1) as f64);
        for i in 0..WIDTH {
            let x = axis_value(m.axes.x, i as f64 / (WIDTH - 1) as f64);
            let v = (m.field)(x, y, t);
            set(LEFT + i, TOP + HEIGHT - 1 - j, v / m.limit);
            if let Some(ref mut data) = csv
                && (i % 8 == 0 || i == WIDTH - 1)
                && (j % 8 == 0 || j == HEIGHT - 1)
            {
                writeln!(data, "{x:.10e},{y:.10e},{v:.10e}").unwrap();
            }
        }
    }
    p
}

// Resolve the typeface only when publishing. Viewing and checking the
// existing pictures and videos needs no locally installed drawing font.
fn plot_font() -> std::path::PathBuf {
    if let Some(path) = std::env::var_os("KELVIN_FONT") {
        return path.into();
    }
    [
        "C:/Windows/Fonts/arial.ttf",
        "/System/Library/Fonts/Supplemental/Arial.ttf",
        "/Library/Fonts/Arial.ttf",
        "/usr/share/fonts/truetype/liberation2/LiberationSans-Regular.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationSans-Regular.ttf",
    ]
    .iter()
    .map(std::path::PathBuf::from)
    .find(|file| file.is_file())
    .expect("set KELVIN_FONT to the path of Arial or Liberation Sans Regular")
}

fn plot_options() -> usvg::Options<'static> {
    let mut opt = usvg::Options::default();
    // Register the actual family in the file. Hard-coding Arial in the
    // drawing would silently omit labels when only Liberation Sans is loaded.
    let db = opt.fontdb_mut();
    db.load_font_data(fs::read(plot_font()).expect("cannot read the plot font"));
    let family = db.faces().next().expect("invalid plot font").families[0]
        .0
        .clone();
    db.set_sans_serif_family(family);
    opt
}

pub fn render(root: &Path, g: &Graph, m: &Map) {
    let opt = plot_options();
    graph_image(g, &opt, root);
    let mut data = format!("{},{},{}\n", m.axes.x.0, m.axes.y.0, m.unit);
    frame(m, &opt, 0., Some(&mut data))
        .save_png(root.join("figures/field.png"))
        .unwrap();
    fs::write(root.join("calculations/field.csv"), data).unwrap();
    let bytes = crate::video::encode(|i| {
        frame(
            m,
            &opt,
            m.time.1 * i as f64 / (crate::video::FRAMES - 1) as f64,
            None,
        )
    });
    fs::write(root.join("videos/wave.webm"), bytes).unwrap();
}
