/** IntIterator is used for implementing interval iterations. */
class IntIterator {

  /** Iterates from min (inclusive) to max (exclusive). */
  function new(min:Int, max:Int): Void

  /** Returns true if the iterator has other items, false otherwise. */
  function hasNext(): Bool

  /** Moves to the next item of the iterator. */
  function next(): Int

}
