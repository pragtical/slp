use std::random::Distribution;

/// A trait representing a distribution of random values for a type.
impl Distribution {

  /// Samples a random value from the distribution, using the specified random source.
  pub fn sample(&self, source: &mut (impl Rng + ?Sized)) -> T { unimplemented!() }

}
