import 'dart:isolate';

/// An unforgeable object that comes back as equal when passed through other isolates.
///
/// Sending a capability object to another isolate, and getting it back, will produce an object that is equal to the original. There is no other way to create objects equal to a capability object.
class Capability {

  /// Create a new unforgeable capability object.
  Capability();

}
