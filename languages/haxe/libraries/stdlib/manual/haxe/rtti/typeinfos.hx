import haxe.rtti.CType.TypeInfos;

/** The general runtime type information. */
class TypeInfos {

  /** Use `TypeInfos.platforms:Platforms` in the `haxe.rtti.CType.TypeInfos` API. */
  var platforms: Platforms

  /** Use `TypeInfos.path:Path` in the `haxe.rtti.CType.TypeInfos` API. */
  var path: Path

  /** Use `TypeInfos.params:TypeParams` in the `haxe.rtti.CType.TypeInfos` API. */
  var params: TypeParams

  /** Use `TypeInfos.module:Path` in the `haxe.rtti.CType.TypeInfos` API. */
  var module: Path

  /** Use `TypeInfos.meta:MetaData` in the `haxe.rtti.CType.TypeInfos` API. */
  var meta: MetaData

  /** Use `TypeInfos.isPrivate:Bool` in the `haxe.rtti.CType.TypeInfos` API. */
  var isPrivate: Bool

  /** Use `TypeInfos.file:Null<String>` in the `haxe.rtti.CType.TypeInfos` API. */
  var file: Null<String>

  /** Use `TypeInfos.doc:Null<String>` in the `haxe.rtti.CType.TypeInfos` API. */
  var doc: Null<String>

}
