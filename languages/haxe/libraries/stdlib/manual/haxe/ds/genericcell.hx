import haxe.ds.GenericStack.GenericCell;

/** A cell of haxe.ds.GenericStack. */
class GenericCell {

  /** Use `GenericCell.new(elt:T, next:GenericCell<T>)` in the `haxe.ds.GenericStack.GenericCell` API. */
  function new(elt:T, next:GenericCell<T>): Void

  /** Use `GenericCell.elt:T` in the `haxe.ds.GenericStack.GenericCell` API. */
  var elt: T

  /** Use `GenericCell.next:GenericCell<T>` in the `haxe.ds.GenericStack.GenericCell` API. */
  var next: GenericCell<T>

}
