import haxe.iterators.StringIteratorUnicode;

/** This iterator can be used to iterate across strings in a cross-platform way. It handles surrogate pairs on platforms that require it. On each iteration, it returns the next character code. */
class StringIteratorUnicode {

  /** Convenience function which can be used as a static extension. */
  static function unicodeIterator(s:String): StringIteratorUnicode

  /** Create a new StringIteratorUnicode over String s. */
  function new(s:String): Void

  /** Use `StringIteratorUnicode.hasNext():Bool` in the `haxe.iterators.StringIteratorUnicode` API. */
  function hasNext(): Bool

  /** Use `StringIteratorUnicode.next():Int` in the `haxe.iterators.StringIteratorUnicode` API. */
  function next(): Int

}
