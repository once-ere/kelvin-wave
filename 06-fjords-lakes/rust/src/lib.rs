//! Local budgets along a forced coastal wave path. We keep the wave speed
//! fixed and check that the induced mean current is small compared with it.
use kelvin_support::{Axes, Graph, Map, Study};
use std::f64::consts::TAU;

#[derive(Clone, Copy)]
pub struct Basin {
    pub name: &'static str,
    pub upper: f64,
    pub lower: f64,
    pub reduced: f64,
    pub rotation: f64,
    pub density: f64,
    pub amplitude: f64,
    pub decay: f64,
    pub thickness: f64,
}
pub const FJORD: Basin = Basin {
    name: "fjord",
    upper: 20.,
    lower: 180.,
    reduced: 0.02,
    rotation: 0.00012,
    density: 1025.,
    amplitude: 1.5,
    decay: 40000.,
    thickness: 8.,
};
pub const LAKE: Basin = Basin {
    name: "lake",
    upper: 10.,
    lower: 40.,
    reduced: 0.01,
    rotation: 0.0001,
    density: 1000.,
    amplitude: 0.6,
    decay: 60000.,
    thickness: 4.,
};
pub const PATH: f64 = 40000.;
pub const DRAG_TIME: f64 = 86400.;
pub const FRACTION: f64 = 0.5;
pub const FLUX_RATIO: f64 = 0.2;
pub struct Budget {
    pub energy: f64,
    pub loss: f64,
    pub force: f64,
    pub mean: f64,
    pub dissipation: f64,
    pub diffusivity: f64,
}
impl Basin {
    pub fn speed(self) -> f64 {
        (self.reduced * self.upper * self.lower / (self.upper + self.lower)).sqrt()
    }
    pub fn radius(self) -> f64 {
        self.speed() / self.rotation
    }
    pub fn envelope(self, x: f64, y: f64) -> f64 {
        self.amplitude * (-x / self.decay - y / self.radius()).exp()
    }
    pub fn budget(self, x: f64, y: f64, fraction: f64, ratio: f64) -> Budget {
        assert!((0.0..=1.).contains(&fraction) && ratio >= 0.);
        let energy = 0.5 * self.density * self.reduced * self.envelope(x, y).powi(2);
        let loss = 2. * self.speed() * energy / self.decay;
        let force = fraction * loss / self.speed();
        let mass = self.density * self.thickness;
        let mean = force * DRAG_TIME / mass;
        // Remove work on the mean once. Assign the remaining power to
        // turbulent dissipation and irreversible mixing in the chosen layer.
        let remaining = loss - force * mean;
        assert!(
            remaining >= 0. && mean < 0.1 * self.speed(),
            "weak-current assumption failed"
        );
        let dissipation = remaining / (mass * (1. + ratio));
        let buoyancy_squared = self.reduced / self.thickness;
        let diffusivity = ratio * dissipation / buoyancy_squared;
        Budget {
            energy,
            loss,
            force,
            mean,
            dissipation,
            diffusivity,
        }
    }
}

pub fn study() -> Study {
    let mut experiment = String::from(
        "basin,x_m,fraction,flux_ratio,energy_J_m2,loss_W_m2,force_N_m2,current_m_s,dissipation_W_kg,diffusivity_m2_s\n",
    );
    for b in [FJORD, LAKE] {
        for i in 0..=40 {
            let x = i as f64 * 1000.;
            for fraction in [0., FRACTION, 1.] {
                for ratio in [0.05, FLUX_RATIO] {
                    let v = b.budget(x, 0., fraction, ratio);
                    experiment += &format!(
                        "{},{x},{fraction},{ratio},{:.9e},{:.9e},{:.9e},{:.9e},{:.9e},{:.9e}\n",
                        b.name, v.energy, v.loss, v.force, v.mean, v.dissipation, v.diffusivity
                    );
                }
            }
        }
    }
    let fj = FJORD.budget(0., 0., FRACTION, FLUX_RATIO);
    let lk = LAKE.budget(0., 0., FRACTION, FLUX_RATIO);
    Study {
        chapter: include_str!("../chapter.md"),
        experiment,
        results: vec![
            ("fjord_speed_m_s", FJORD.speed()),
            ("lake_speed_m_s", LAKE.speed()),
            ("fjord_radius_km", FJORD.radius() / 1000.),
            ("lake_radius_km", LAKE.radius() / 1000.),
            ("fjord_energy_J_m2", fj.energy),
            ("lake_energy_J_m2", lk.energy),
            ("fjord_loss_W_m2", fj.loss),
            ("lake_loss_W_m2", lk.loss),
            ("fjord_current_mm_s", fj.mean * 1000.),
            ("lake_current_mm_s", lk.mean * 1000.),
            ("fjord_dissipation_W_kg", fj.dissipation),
            ("lake_dissipation_W_kg", lk.dissipation),
            ("fjord_diffusivity_m2_s", fj.diffusivity),
            ("lake_diffusivity_m2_s", lk.diffusivity),
            ("fjord_lost_fraction", 1. - (-2. * PATH / FJORD.decay).exp()),
            ("lake_lost_fraction", 1. - (-2. * PATH / LAKE.decay).exp()),
        ],
        graph: Graph {
            axes: Axes {
                title: "A weaker wave drives a smaller mean current",
                x: ("Distance along the shore (km)", 0., 40.),
                y: ("Mean current (mm/s)", 0., 8.),
            },
            keys: ["Fjord", "Lake"],
            curves: |x| {
                [FJORD, LAKE].map(|b| 1000. * b.budget(x * 1000., 0., FRACTION, FLUX_RATIO).mean)
            },
        },
        map: Map {
            axes: Axes {
                title: "A forced internal wave travels into a fjord",
                x: ("Distance from the mouth (km)", 0., 40.),
                y: ("Offshore distance (km)", 0., 8.),
            },
            unit: "Interface depression (m)",
            limit: 1.5,
            time: ("hours", 12.),
            field: |x, y, t| {
                FJORD.envelope(1000. * x, 1000. * y)
                    * (TAU * (1000. * x / FJORD.speed() - 3600. * t) / 43200.).cos()
            },
        },
    }
}
