import haxe.ds.GenericStack;

/** A stack of elements. */
class GenericStack {

  /** Creates a new empty GenericStack. */
  function new(): Void

  /** Use `GenericStack.head:GenericCell<T>` in the `haxe.ds.GenericStack` API. */
  var head: GenericCell<T>

  /** Pushes element item onto the stack. */
  function add(item:T): Void

  /** Returns the topmost stack element without removing it. */
  function first(): Null<T>

  /** Tells if the stack is empty. */
  function isEmpty(): Bool

  /** Returns an iterator over the elements of this GenericStack. */
  function iterator(): Iterator<T>

  /** Returns the topmost stack element and removes it. */
  function pop(): Null<T>

  /** Removes the first element which is equal to v according to the == operator. */
  function remove(v:T): Bool

  /** Returns a String representation of this GenericStack. */
  function toString(): String

}
