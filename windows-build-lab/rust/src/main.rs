//! Integrate the part of a measured flow above a threshold.
//! Times are seconds. Discharges and the limit are cubic metres per second.

fn excess(samples: &[(f64, f64)], limit: f64) -> Result<f64, &'static str> {
    if samples.len() < 2 || !limit.is_finite() {
        return Err("need two readings and a finite limit");
    }
    let mut total = 0.0;
    for pair in samples.windows(2) {
        let (t0, q0) = pair[0];
        let (t1, q1) = pair[1];
        let (dt, a, b) = (t1 - t0, q0 - limit, q1 - limit);
        if dt <= 0.0 || ![dt, a, b].iter().all(|v| v.is_finite()) {
            return Err("times must increase and differences must be finite");
        }

        // Interpolate a straight line between readings. When it crosses the
        // limit, only the triangle on the positive side contributes volume.
        let high = a.max(b);
        let low = a.min(b);
        total += if high <= 0.0 {
            0.0
        } else if low >= 0.0 {
            dt * (0.5 * a + 0.5 * b)
        } else {
            let fraction_above = 1.0 / (1.0 - low / high);
            (dt * fraction_above) * (0.5 * high)
        };
    }
    if !total.is_finite() {
        return Err("volume is out of range");
    }
    Ok(total)
}

fn main() {
    let readings = [(0., 0.), (3., 4.), (8., 2.), (10., 0.)];
    let volume = excess(&readings, 2.).expect("valid measurements");
    assert!((volume - 6.5).abs() < 1e-12);
    println!("pulse: {volume:.2} cubic metres above the limit");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn uneven_times_use_actual_interval_widths() {
        let s = [(0., 0.), (3., 4.), (8., 2.), (10., 0.)];
        assert_eq!(excess(&s, 0.), Ok(23.));
        assert_eq!(excess(&s, 2.), Ok(6.5));
        assert_eq!(excess(&s, 4.), Ok(0.));
    }

    #[test]
    fn crossing_works_in_both_directions() {
        assert_eq!(excess(&[(0., 1.), (4., 5.)], 2.), Ok(4.5));
        assert_eq!(excess(&[(0., 5.), (4., 1.)], 2.), Ok(4.5));
    }

    #[test]
    fn reject_missing_unordered_and_nonfinite_readings() {
        assert!(excess(&[], 0.).is_err());
        assert!(excess(&[(2., 1.), (2., 2.)], 1.).is_err());
        assert!(excess(&[(2., 1.), (1., 2.)], 1.).is_err());
        assert!(excess(&[(0., 1.), (1., f64::NAN)], 0.).is_err());
        assert!(excess(&[(0., 1.), (1., 3.)], f64::INFINITY).is_err());
    }
}
