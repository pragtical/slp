import haxe.macro.Type.EnumType;

/** Represents an enum type. */
class EnumType {

  /** Use `EnumType.pos:Position` in the `haxe.macro.Type.EnumType` API. */
  var pos: Position

  /** Use `EnumType.params:Array<TypeParameter>` in the `haxe.macro.Type.EnumType` API. */
  var params: Array<TypeParameter>

  /** Use `EnumType.pack:Array<String>` in the `haxe.macro.Type.EnumType` API. */
  var pack: Array<String>

  /** Use `EnumType.names:Array<String>` in the `haxe.macro.Type.EnumType` API. */
  var names: Array<String>

  /** Use `EnumType.name:String` in the `haxe.macro.Type.EnumType` API. */
  var name: String

  /** Use `EnumType.module:String` in the `haxe.macro.Type.EnumType` API. */
  var module: String

  /** Use `EnumType.meta:MetaAccess` in the `haxe.macro.Type.EnumType` API. */
  var meta: MetaAccess

  /** Use `EnumType.isPrivate:Bool` in the `haxe.macro.Type.EnumType` API. */
  var isPrivate: Bool

  /** Use `EnumType.isExtern:Bool` in the `haxe.macro.Type.EnumType` API. */
  var isExtern: Bool

  /** Use `EnumType.exclude():Void` in the `haxe.macro.Type.EnumType` API. */
  function exclude(): Void

  /** Use `EnumType.doc:Null<String>` in the `haxe.macro.Type.EnumType` API. */
  var doc: Null<String>

  /** Use `EnumType.constructs:Map<String, EnumField>` in the `haxe.macro.Type.EnumType` API. */
  var constructs: Map<String, EnumField>

}
