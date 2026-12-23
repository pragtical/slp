// `semver` is a library for processing versions, that use the [semver][semver] format.
module semver

  // Increment represents the different types of version increments.
  pub enum Increment
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s EmptyInputError) msg() string
  // Return the error message for display or logging. Use the error type for programmatic handling.
  pub fn (s InvalidVersionFormatError) msg() string

  // increment returns a `Version` structure with incremented values.
  pub fn (s Version) increment(typ Increment) Version

  // satisfies returns `true` if the `input` expression can be validated to `true` when run against this `Version`.
  // Example: assert semver.build(1,0,0).satisfies('<=2.0.0')
  // Example: assert semver.build(1,0,0).satisfies('>=2.0.0') == false
  pub fn (s Version) satisfies(input string) bool

  // satisfies_or_error is satisfies, but it reports an unparseable range as an error
  // rather than as a miss, so a caller can tell a broken constraint from a genuine one.
  // satisfies keeps returning false for that case, because changing it would break
  // every caller at once and the ones that need the distinction can move over.
  pub fn (s Version) satisfies_or_error(input string) !bool

  // str returns the `string` representation of the `Version`.
  pub fn (s Version) str() string

  // build returns a `Version` structure with given `major`, `minor` and `patch` versions.
  pub fn build(major int, minor int, patch int) Version
  // Coerce using the `semver` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn coerce(input string) !Version

  // * Constructor.
  // from returns a `Version` structure parsed from `input` `string`.
  pub fn from(input string) !Version

  // is_valid returns `true` if the `input` `string` can be converted to
  // a  (semantic) `Version` struct.
  pub fn is_valid(input string) bool

  // is_valid_range reports whether input parses as a range at all. It exists so a
  // caller can reject a broken constraint before it is used, rather than discovering
  // the problem as a result that looks like a genuine miss.
  pub fn is_valid_range(input string) bool

  // * Structures.
  // `Version` represents a semantic version in semver format.
  pub struct Version {
  pub:
    // Major of `Version`. Used by `str()`.
    major int
    // Metadata of `Version`. Used by `str()`.
    metadata string
    // Minor of `Version`. Used by `str()`.
    minor int
    // Patch of `Version`. Used by `str()`.
    patch int
    // Prerelease of `Version`. Used by `str()`.
    prerelease string
  }
