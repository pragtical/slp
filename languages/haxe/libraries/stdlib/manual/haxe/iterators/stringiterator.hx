import haxe.iterators.StringIterator;

/** This iterator can be used to iterate over char codes in a string. */
class StringIterator {

  /** Create a new StringIterator over String s. */
  function new(s:String): Void

  /** Use `StringIterator.hasNext():Bool` in the `haxe.iterators.StringIterator` API. */
  function hasNext(): Bool

  /** Use `StringIterator.next():Int` in the `haxe.iterators.StringIterator` API. */
  function next(): Int

}
