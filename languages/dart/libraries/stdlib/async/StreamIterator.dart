import 'dart:async';

/// An Iterator-like interface for the values of a Stream.
///
/// This wraps a Stream and a subscription on the stream. It listens on the stream, and completes the future returned by moveNext when the next value becomes available.
class StreamIterator {

  /// Create a StreamIterator on `stream`.
  StreamIterator(Stream<T> stream);

  /// Cancels the stream iterator (and the underlying stream subscription) early.
  ///
  /// The stream iterator is automatically canceled if the moveNext future completes with either `false` or an error.
  Future cancel();

  /// The current value of the stream.
  ///
  /// When a moveNext call completes with `true`, the current field holds the most recent event of the stream, and it stays like that until the next call to moveNext. This value must only be read after a call to moveNext has completed with `true`, and only until the moveNext is called again.
  T current;

  /// Wait for the next stream value to be available.
  ///
  /// Returns a future which will complete with either `true` or `false`. Completing with `true` means that another event has been received and can be read as current. Completing with `false` means that the stream iteration is done and no further events will ever be available. The future may complete with an error, if the stream produces an error, which also ends iteration.
  Future<bool> moveNext();

}
