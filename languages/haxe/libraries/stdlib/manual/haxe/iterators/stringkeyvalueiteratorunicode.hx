import haxe.iterators.StringKeyValueIteratorUnicode;

/** This iterator can be used to iterate across strings in a cross-platform way. It handles surrogate pairs on platforms that require it. On each iteration, it returns the next character offset as key and the next character code as value. */
class StringKeyValueIteratorUnicode {

  /** Convenience function which can be used as a static extension. */
  static function unicodeKeyValueIterator(s:String): StringKeyValueIteratorUnicode

  /** Create a new StringKeyValueIteratorUnicode over String s. */
  function new(s:String): Void

  /** Use `StringKeyValueIteratorUnicode.hasNext():Bool` in the `haxe.iterators.StringKeyValueIteratorUnicode` API. */
  function hasNext(): Bool

  /** Use `StringKeyValueIteratorUnicode.next():{value:Int, key:Int}` in the `haxe.iterators.StringKeyValueIteratorUnicode` API. */
  function next(): {value:Int, key:Int}

}
