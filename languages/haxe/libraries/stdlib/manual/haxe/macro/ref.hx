import haxe.macro.Type.Ref;

/** Represents a reference to internal compiler structure. It exists to avoid expensive encoding if it is not required and to ensure that physical equality remains intact. */
class Ref {

  /** Use `Ref.toString():String` in the `haxe.macro.Type.Ref` API. */
  function toString(): String

  /** Use `Ref.get():T` in the `haxe.macro.Type.Ref` API. */
  function get(): T

}
