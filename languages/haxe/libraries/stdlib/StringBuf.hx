/** A String buffer is an efficient way to build a big string by appending small elements together. */
class StringBuf {

  /** The length of `this` StringBuf in characters. */
  var length: Int

  /** Appends the character identified by `c` to `this` StringBuf. */
  function addChar(c:Int): Void

  /** Appends a substring of `s` to `this` StringBuf. */
  function addSub(s:String, pos:Int, ?len:Int): Void

  /** Removes all characters from `this` StringBuf, making it possible to reuse it. */
  function clear(): Void

  /** Returns the content of `this` StringBuf as String. */
  function toString(): String
}
