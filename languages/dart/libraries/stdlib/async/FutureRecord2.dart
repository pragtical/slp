import 'dart:async';

/// Parallel operations on a record of futures.
///
/// Waits for futures concurrently.
///
/// Available since Dart 3.0.
extension FutureRecord2 {

  /// Waits for futures concurrently.
  ///
  /// Waits for all the futures in this record. Returns a record of the values, if all futures are successful.
  Future<(T1, T2)> wait;

}
