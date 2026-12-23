import 'dart:async';

/// Base class for implementing StreamTransformer.
///
/// Contains default implementations of every method except bind.
class StreamTransformerBase implements StreamTransformer {

  /// Declared by `dart:async`. Use `StreamTransformerBase();` on `StreamTransformerBase`.
  StreamTransformerBase();

  /// Provides a `StreamTransformer<RS, RT>` view of this stream transformer.
  ///
  /// The resulting transformer will check at run-time that all data events of the stream it transforms are actually instances of `S`, and it will check that all data events produced by this transformer are actually instances of `RT`.
  StreamTransformer<RS, RT> cast<RS, RT>();

}
