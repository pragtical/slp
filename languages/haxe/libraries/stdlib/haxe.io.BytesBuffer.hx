import haxe.io.BytesBuffer;
/** Append bytes from several sources, then call getBytes once to take the accumulated data. */
class BytesBuffer {

  /** The length of the buffer in bytes. */
  var length: Int

  /** Returns either a copy or a reference of the current bytes. Once called, the buffer should no longer be used. */
  function getBytes(): Bytes
}
