// Use `import rand.config` for config support. The module provides `NormalConfigStruct`, `PRNGConfigStruct` and `ShuffleConfigStruct`.
module config

  // validate_for is a helper function for validating the configuration struct for the given array.
  pub fn (s ShuffleConfigStruct) validate_for(a []T) !

  // Configuration struct for generating normally distributed floats. The default value for
  // `mu` is 0 and the default value for `sigma` is 1.
  pub struct NormalConfigStruct {
  pub:

    // Defaults to `0.0` when omitted from the `NormalConfigStruct` initializer.
    mu f64

    // Defaults to `1.0` when omitted from the `NormalConfigStruct` initializer.
    sigma f64
  }

  // PRNGConfigStruct configures a new instance of the default RNG.
  // An omitted or empty seed uses the current time. A nonempty seed must contain two u32s.
  // Explicit seed storage remains owned by the caller; new_default only reads its values.
  pub struct PRNGConfigStruct {
  pub:
    // Seed of `PRNGConfigStruct`. Iterate over `obj.seed_` or inspect `obj.seed_.len` before indexing.
    seed_ []u32
  }

  // Configuration struct for the shuffle functions.
  // The start index is inclusive and the end index is exclusive.
  // Set the end to 0 to shuffle until the end of the array.
  pub struct ShuffleConfigStruct {
  pub:
    // Ending position of the span described by `ShuffleConfigStruct`. Example initializer: `end: 7`. Used by `validate_for()`.
    end int
    // Starting position of the span described by `ShuffleConfigStruct`. Example initializer: `start: 0`. Used by `validate_for()`.
    start int
  }
