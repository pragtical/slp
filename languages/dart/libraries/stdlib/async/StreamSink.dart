import 'dart:async';

/// A object that accepts stream events both synchronously and asynchronously.
///
/// A StreamSink combines the methods from StreamConsumer and EventSink.
class StreamSink implements EventSink, StreamConsumer {

  /// Tells the stream sink that no further streams will be added.
  ///
  /// This allows the stream sink to complete any remaining work and release resources that are no longer needed
  Future close();

  /// Return a future which is completed when the StreamSink is finished.
  ///
  /// If the `StreamSink` fails with an error, perhaps in response to adding events using add, addError or close, the done future will complete with that error.
  Future done;

}
