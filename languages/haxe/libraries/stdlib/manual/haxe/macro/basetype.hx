import haxe.macro.Type.BaseType;

/** The information that all types (ClassType, EnumType, DefType, AbstractType) have in common. */
class BaseType {

  /** Use `BaseType.pos:Position` in the `haxe.macro.Type.BaseType` API. */
  var pos: Position

  /** Use `BaseType.params:Array<TypeParameter>` in the `haxe.macro.Type.BaseType` API. */
  var params: Array<TypeParameter>

  /** Use `BaseType.pack:Array<String>` in the `haxe.macro.Type.BaseType` API. */
  var pack: Array<String>

  /** Use `BaseType.name:String` in the `haxe.macro.Type.BaseType` API. */
  var name: String

  /** Use `BaseType.module:String` in the `haxe.macro.Type.BaseType` API. */
  var module: String

  /** Use `BaseType.meta:MetaAccess` in the `haxe.macro.Type.BaseType` API. */
  var meta: MetaAccess

  /** Use `BaseType.isPrivate:Bool` in the `haxe.macro.Type.BaseType` API. */
  var isPrivate: Bool

  /** Use `BaseType.isExtern:Bool` in the `haxe.macro.Type.BaseType` API. */
  var isExtern: Bool

  /** Use `BaseType.exclude():Void` in the `haxe.macro.Type.BaseType` API. */
  function exclude(): Void

  /** Use `BaseType.doc:Null<String>` in the `haxe.macro.Type.BaseType` API. */
  var doc: Null<String>

}
