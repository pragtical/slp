/// A generic destination for data.
///
/// Multiple data values can be put into a sink, and when no more data is available, the sink should be closed.
class Sink {

  /// Adds `data` to the sink.
  ///
  /// Must not be called after a call to close.
  void add(T data);

  /// Closes the sink.
  ///
  /// The add method must not be called after this method.
  void close();

}
