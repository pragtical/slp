import haxe.rtti.CType.Typedef;

/** The typedef runtime information. */
class Typedef {

  /** Use `Typedef.types:Map<String, CType>` in the `haxe.rtti.CType.Typedef` API. */
  var types: Map<String, CType>

  /** Use `Typedef.type:CType` in the `haxe.rtti.CType.Typedef` API. */
  var type: CType

  /** Use `Typedef.platforms:Platforms` in the `haxe.rtti.CType.Typedef` API. */
  var platforms: Platforms

  /** Use `Typedef.path:Path` in the `haxe.rtti.CType.Typedef` API. */
  var path: Path

  /** Use `Typedef.params:TypeParams` in the `haxe.rtti.CType.Typedef` API. */
  var params: TypeParams

  /** Use `Typedef.module:Path` in the `haxe.rtti.CType.Typedef` API. */
  var module: Path

  /** Use `Typedef.meta:MetaData` in the `haxe.rtti.CType.Typedef` API. */
  var meta: MetaData

  /** Use `Typedef.isPrivate:Bool` in the `haxe.rtti.CType.Typedef` API. */
  var isPrivate: Bool

  /** Use `Typedef.file:Null<String>` in the `haxe.rtti.CType.Typedef` API. */
  var file: Null<String>

  /** Use `Typedef.doc:Null<String>` in the `haxe.rtti.CType.Typedef` API. */
  var doc: Null<String>

}
