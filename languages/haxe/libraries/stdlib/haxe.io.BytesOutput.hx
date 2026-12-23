import haxe.io.BytesOutput;
/** Write values using the Output API and retrieve the serialized bytes with getBytes. */
class BytesOutput {

  /** The length of the stream in bytes. */
  var length: Int

  /** Returns the `Bytes` of this output. */
  function getBytes(): Bytes
}
