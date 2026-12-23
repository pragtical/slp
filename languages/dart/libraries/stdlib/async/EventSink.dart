import 'dart:async';

/// A Sink that supports adding errors.
///
/// This makes it suitable for capturing the results of asynchronous computations, which can complete with a value or an error.
class EventSink implements Sink {

  /// Adds a data `event` to the sink.
  ///
  /// Must not be called on a closed sink.
  void add(T event);

  /// Adds an `error` to the sink.
  ///
  /// Must not be called on a closed sink.
  void addError(Object error, [ StackTrace? stackTrace ]);

  /// Closes the sink.
  ///
  /// Calling this method more than once is allowed, but does nothing.
  void close();

}
