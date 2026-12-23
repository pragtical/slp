import 'dart:async';

/// Available since Dart 3.0.
extension FutureIterable {

  /// Waits for futures concurrently.
  ///
  /// Waits for all the futures in this iterable. Returns a list of the resulting values, in the same order as the futures which created them, if all futures are successful.
  Future<List<T>> wait;

}
