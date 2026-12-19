//! Coastal Kelvin wave equations from the supplied Google Gemini calculator.
//! See AI_Attribution_Statement.txt. The parameters, checks and additional
//! diagnostics below make the same calculation usable for Notebook 01.
//! Lengths are in metres, times in seconds and masses in kilograms.

/// Water occupies y >= 0. East is along the coast, north is offshore.
/// The wave travels east with positive Coriolis parameter f.
#[derive(Clone, Copy, Debug)]
pub struct Wave {
    pub gravity: f64,
    pub mean_depth: f64,
    pub density: f64,
    pub coriolis_param: f64,
    /// Crest elevation above rest at the wall. Crest-to-trough height is twice this.
    pub amplitude: f64,
    pub wavelength: f64,
}

pub const GEMINI: Wave = Wave {
    gravity: 9.81,
    mean_depth: 100.0,
    density: 1025.0,
    coriolis_param: 1.0e-4,
    amplitude: 0.5,
    wavelength: 500_000.0,
};

/// Notebook 01 leaves density symbolic. Keep Gemini's value for pressure only.
pub const NOTEBOOK_01: Wave = Wave {
    mean_depth: 40.0,
    amplitude: 0.20,
    wavelength: 400_000.0,
    ..GEMINI
};

#[derive(Debug)]
pub struct Sample {
    pub speed: f64,
    pub radius: f64,
    pub elevation: f64,
    pub pressure_anomaly: f64,
    pub alongshore_velocity: f64,
    pub cross_shore_velocity: f64,
    /// Rate at which the surface rises at a fixed horizontal position.
    pub elevation_rate: f64,
    /// H times the eastward derivative of the eastward velocity.
    pub depth_times_velocity_gradient: f64,
}

impl Sample {
    /// The linear continuity equation predicts zero for this sum.
    /// A small remainder can result from floating-point arithmetic.
    pub fn mass_conservation_residual(&self) -> f64 {
        self.elevation_rate + self.depth_times_velocity_gradient
    }

    /// Wave energy per unit area is proportional to squared elevation here.
    /// Integrating exp(-2y/R) from 0 to Y and dividing by the integral from
    /// 0 to infinity gives 1 - exp(-2Y/R). exp_m1 also works for small Y/R.
    pub fn energy_fraction(&self, offshore_limit: f64) -> Result<f64, &'static str> {
        if !offshore_limit.is_finite() || offshore_limit < 0.0 {
            return Err("the offshore limit must be finite and nonnegative");
        }
        Ok(-(-2.0 * (offshore_limit / self.radius)).exp_m1())
    }
}

impl Wave {
    /// Evaluate the translating wave and the two nonzero terms in continuity.
    /// The positive-speed, northern-ocean solution requires f > 0. Taking
    /// |f| alone would conceal a reversal of the transverse force balance.
    pub fn sample(&self, east: f64, north: f64, time: f64) -> Result<Sample, &'static str> {
        let positive = [
            self.gravity,
            self.mean_depth,
            self.density,
            self.coriolis_param,
            self.amplitude,
            self.wavelength,
        ];
        if positive.iter().any(|p| !p.is_finite() || *p <= 0.0) {
            return Err(
                "gravity, depth, density, f, amplitude and wavelength must be finite and positive",
            );
        }
        if !east.is_finite() || !north.is_finite() || !time.is_finite() || north < 0.0 {
            return Err("coordinates and time must be finite, with north >= 0");
        }

        let speed = (self.gravity * self.mean_depth).sqrt();
        let radius = speed / self.coriolis_param;
        let wavenumber = std::f64::consts::TAU / self.wavelength;
        let angular_frequency = speed * wavenumber;
        let phase = wavenumber * east - angular_frequency * time;
        let envelope = self.amplitude * (-north / radius).exp();
        let elevation = envelope * phase.cos();

        // At a fixed submerged elevation the change in water-column weight
        // per unit horizontal area is density times gravity times elevation.
        let pressure_anomaly = self.density * self.gravity * elevation;
        let velocity_factor = (self.gravity / self.mean_depth).sqrt();
        let alongshore_velocity = velocity_factor * elevation;
        // A solid wall enforces v = 0 at y = 0. This particular Kelvin wave
        // also has v = 0 throughout the water, so its y derivative vanishes.
        let cross_shore_velocity = 0.0;

        // Differentiate cos(kx - omega*t) separately with respect to t and x.
        // The derivatives have opposite signs. Do not set the sum to zero by hand.
        let elevation_rate = envelope * angular_frequency * phase.sin();
        let du_dx = -velocity_factor * envelope * wavenumber * phase.sin();
        let depth_times_velocity_gradient = self.mean_depth * du_dx;
        if speed <= 0.0
            || radius <= 0.0
            || ![
                speed,
                radius,
                elevation,
                pressure_anomaly,
                alongshore_velocity,
                elevation_rate,
                depth_times_velocity_gradient,
            ]
            .iter()
            .all(|x| x.is_finite())
        {
            return Err("wave quantities outside the numerical range");
        }
        Ok(Sample {
            speed,
            radius,
            elevation,
            pressure_anomaly,
            alongshore_velocity,
            cross_shore_velocity,
            elevation_rate,
            depth_times_velocity_gradient,
        })
    }
}
