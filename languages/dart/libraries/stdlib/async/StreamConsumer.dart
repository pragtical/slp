import 'dart:async';

/// Abstract interface for a "sink" accepting multiple entire streams.
///
/// A consumer can accept a number of consecutive streams using addStream, and when no further data need to be added, the close method tells the consumer to complete its work and shut down.
class StreamConsumer {

  /// Consumes the elements of `stream`.
  ///
  /// Listens on `stream` and does something for each event.
  Future addStream(Stream<S> stream);

  /// Tells the consumer that no further streams will be added.
  ///
  /// This allows the consumer to complete any remaining work and release resources that are no longer needed
  Future close();

}
