import 'dart:async';

/// A stream controller that delivers its events synchronously.
///
/// A synchronous stream controller is intended for cases where an already asynchronous event triggers an event on a stream.
class SynchronousStreamController implements StreamController {

  /// Adds event to the controller's stream.
  ///
  /// As StreamController.add, but must not be called while an event is being added by add, addError or close.
  void add(T data);

  /// Adds error to the controller's stream.
  ///
  /// As StreamController.addError, but must not be called while an event is being added by add, addError or close.
  void addError(Object error, [ StackTrace? stackTrace ]);

  /// Closes the controller's stream.
  ///
  /// As StreamController.close, but must not be called while an event is being added by add, addError or close.
  Future close();

}
