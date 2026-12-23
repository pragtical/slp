import haxe.rtti.CType.Enumdef;

/** The enum runtime type information. */
class Enumdef {

  /** Use `Enumdef.platforms:Platforms` in the `haxe.rtti.CType.Enumdef` API. */
  var platforms: Platforms

  /** Use `Enumdef.path:Path` in the `haxe.rtti.CType.Enumdef` API. */
  var path: Path

  /** Use `Enumdef.params:TypeParams` in the `haxe.rtti.CType.Enumdef` API. */
  var params: TypeParams

  /** Use `Enumdef.module:Path` in the `haxe.rtti.CType.Enumdef` API. */
  var module: Path

  /** Use `Enumdef.meta:MetaData` in the `haxe.rtti.CType.Enumdef` API. */
  var meta: MetaData

  /** Use `Enumdef.isPrivate:Bool` in the `haxe.rtti.CType.Enumdef` API. */
  var isPrivate: Bool

  /** Use `Enumdef.isExtern:Bool` in the `haxe.rtti.CType.Enumdef` API. */
  var isExtern: Bool

  /** Use `Enumdef.file:Null<String>` in the `haxe.rtti.CType.Enumdef` API. */
  var file: Null<String>

  /** Use `Enumdef.doc:Null<String>` in the `haxe.rtti.CType.Enumdef` API. */
  var doc: Null<String>

  /** Use `Enumdef.constructors:Array<EnumField>` in the `haxe.rtti.CType.Enumdef` API. */
  var constructors: Array<EnumField>

}
