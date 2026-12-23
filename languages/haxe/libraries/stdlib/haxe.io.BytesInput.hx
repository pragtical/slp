import haxe.io.BytesInput;
/** Read a byte buffer through the Input API. A position and length can restrict reads to a subrange. */
class BytesInput {

  /** The current position in the stream in bytes. */
  var position: Int

  /** The length of the stream in bytes. */
  var length: Int
}
