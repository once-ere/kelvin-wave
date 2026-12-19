//! Launch this study with its own equations and comparison experiment.
mod profiles;
fn main() {
    kelvin_support::run_with_profiles(baroclinic_ocean::study(), profiles::experiment());
}
