import haxe.macro.Type.TypeParameter;

/** Represents the declaration of type parameters. */
class TypeParameter {

  /** Use `TypeParameter.t:Type` in the `haxe.macro.Type.TypeParameter` API. */
  var t: Type

  /** Use `TypeParameter.name:String` in the `haxe.macro.Type.TypeParameter` API. */
  var name: String

  /** Use `TypeParameter.defaultType:Null<Type>` in the `haxe.macro.Type.TypeParameter` API. */
  var defaultType: Null<Type>

}
