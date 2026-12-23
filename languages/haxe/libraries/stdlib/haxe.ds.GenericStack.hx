import haxe.ds.GenericStack;
/** Last-in, first-out collection. Use add to push a value and pop to remove the most recent one. */
class GenericStack {

  /** Returns the topmost stack element without removing it. */
  function first(): Null<T>

  /** Returns the topmost stack element and removes it. */
  function pop(): Null<T>

  /** Tells if the stack is empty. */
  function isEmpty(): Bool

  /** Removes the first element which is equal to `v` according to the `==` operator. */
  function remove(v:T): Bool

  /** Returns an iterator over the elements of `this` GenericStack. */
  function iterator(): Iterator<T>
}
