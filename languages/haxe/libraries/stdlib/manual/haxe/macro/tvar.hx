import haxe.macro.Type.TVar;

/** Represents a variable in the typed AST. */
class TVar {

  /** Use `TVar.t:Type` in the `haxe.macro.Type.TVar` API. */
  var t: Type

  /** Use `TVar.name:String` in the `haxe.macro.Type.TVar` API. */
  var name: String

  /** Use `TVar.meta:Null<MetaAccess>` in the `haxe.macro.Type.TVar` API. */
  var meta: Null<MetaAccess>

  /** Use `TVar.isStatic:Bool` in the `haxe.macro.Type.TVar` API. */
  var isStatic: Bool

  /** Use `TVar.id:Int` in the `haxe.macro.Type.TVar` API. */
  var id: Int

  /** Use `TVar.extra:Null<{params:Array<TypeParameter>, expr:Null<TypedExpr>}>` in the `haxe.macro.Type.TVar` API. */
  var extra: Null<{params:Array<TypeParameter>, expr:Null<TypedExpr>}>

  /** Use `TVar.capture:Bool` in the `haxe.macro.Type.TVar` API. */
  var capture: Bool

}
