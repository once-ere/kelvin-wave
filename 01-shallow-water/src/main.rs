//! Launch this study with its own equations and comparison experiment.
mod profiles;
fn main() {
    kelvin_support::run_with_profiles(shallow_water::study(), profiles::experiment());
}
