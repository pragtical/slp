import haxe.macro.Type.EnumField;

/** Represents an enum constructor. */
class EnumField {

  /** Use `EnumField.type:Type` in the `haxe.macro.Type.EnumField` API. */
  var type: Type

  /** Use `EnumField.pos:Position` in the `haxe.macro.Type.EnumField` API. */
  var pos: Position

  /** Use `EnumField.params:Array<TypeParameter>` in the `haxe.macro.Type.EnumField` API. */
  var params: Array<TypeParameter>

  /** Use `EnumField.name:String` in the `haxe.macro.Type.EnumField` API. */
  var name: String

  /** Use `EnumField.meta:MetaAccess` in the `haxe.macro.Type.EnumField` API. */
  var meta: MetaAccess

  /** Use `EnumField.index:Int` in the `haxe.macro.Type.EnumField` API. */
  var index: Int

  /** Use `EnumField.doc:Null<String>` in the `haxe.macro.Type.EnumField` API. */
  var doc: Null<String>

}
