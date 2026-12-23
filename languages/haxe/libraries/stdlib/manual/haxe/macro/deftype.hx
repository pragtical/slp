import haxe.macro.Type.DefType;

/** Represents a typedef. */
class DefType {

  /** Use `DefType.type:Type` in the `haxe.macro.Type.DefType` API. */
  var type: Type

  /** Use `DefType.pos:Position` in the `haxe.macro.Type.DefType` API. */
  var pos: Position

  /** Use `DefType.params:Array<TypeParameter>` in the `haxe.macro.Type.DefType` API. */
  var params: Array<TypeParameter>

  /** Use `DefType.pack:Array<String>` in the `haxe.macro.Type.DefType` API. */
  var pack: Array<String>

  /** Use `DefType.name:String` in the `haxe.macro.Type.DefType` API. */
  var name: String

  /** Use `DefType.module:String` in the `haxe.macro.Type.DefType` API. */
  var module: String

  /** Use `DefType.meta:MetaAccess` in the `haxe.macro.Type.DefType` API. */
  var meta: MetaAccess

  /** Use `DefType.isPrivate:Bool` in the `haxe.macro.Type.DefType` API. */
  var isPrivate: Bool

  /** Use `DefType.isExtern:Bool` in the `haxe.macro.Type.DefType` API. */
  var isExtern: Bool

  /** Use `DefType.exclude():Void` in the `haxe.macro.Type.DefType` API. */
  function exclude(): Void

  /** Use `DefType.doc:Null<String>` in the `haxe.macro.Type.DefType` API. */
  var doc: Null<String>

}
