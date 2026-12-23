import haxe.rtti.CType.Abstractdef;

/** The abstract type runtime information. */
class Abstractdef {

  /** Use `Abstractdef.to:Array<{t:CType, field:Null<String>}>` in the `haxe.rtti.CType.Abstractdef` API. */
  var to: Array<{t:CType, field:Null<String>}>

  /** Use `Abstractdef.platforms:Platforms` in the `haxe.rtti.CType.Abstractdef` API. */
  var platforms: Platforms

  /** Use `Abstractdef.path:Path` in the `haxe.rtti.CType.Abstractdef` API. */
  var path: Path

  /** Use `Abstractdef.params:TypeParams` in the `haxe.rtti.CType.Abstractdef` API. */
  var params: TypeParams

  /** Use `Abstractdef.module:Path` in the `haxe.rtti.CType.Abstractdef` API. */
  var module: Path

  /** Use `Abstractdef.meta:MetaData` in the `haxe.rtti.CType.Abstractdef` API. */
  var meta: MetaData

  /** Use `Abstractdef.isPrivate:Bool` in the `haxe.rtti.CType.Abstractdef` API. */
  var isPrivate: Bool

  /** Use `Abstractdef.impl:Classdef` in the `haxe.rtti.CType.Abstractdef` API. */
  var impl: Classdef

  /** Use `Abstractdef.from:Array<{t:CType, field:Null<String>}>` in the `haxe.rtti.CType.Abstractdef` API. */
  var from: Array<{t:CType, field:Null<String>}>

  /** Use `Abstractdef.file:Null<String>` in the `haxe.rtti.CType.Abstractdef` API. */
  var file: Null<String>

  /** Use `Abstractdef.doc:Null<String>` in the `haxe.rtti.CType.Abstractdef` API. */
  var doc: Null<String>

  /** Use `Abstractdef.athis:CType` in the `haxe.rtti.CType.Abstractdef` API. */
  var athis: CType

}
