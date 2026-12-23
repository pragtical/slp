import haxe.iterators.StringKeyValueIterator;

/** This iterator can be used to iterate over char indexes and char codes in a string. */
class StringKeyValueIterator {

  /** Create a new StringKeyValueIterator over String s. */
  function new(s:String): Void

  /** Use `StringKeyValueIterator.hasNext():Bool` in the `haxe.iterators.StringKeyValueIterator` API. */
  function hasNext(): Bool

  /** Use `StringKeyValueIterator.next():{value:Int, key:Int}` in the `haxe.iterators.StringKeyValueIterator` API. */
  function next(): {value:Int, key:Int}

}
