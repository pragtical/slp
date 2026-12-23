import 'dart:async';

/// Parallel operations on a record of futures.
///
/// Available since Dart 3.0.
extension FutureRecord9 {

  /// Waits for futures concurrently.
  ///
  /// Waits for all the futures in this record. Returns a record of the values, if all futures are successful.
  Future<(T1, T2, T3, T4, T5, T6, T7, T8, T9)> wait;

}
