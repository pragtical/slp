import haxe.rtti.CType.Classdef;

/** The runtime class definition information. */
class Classdef {

  /** Use `Classdef.tdynamic:Null<CType>` in the `haxe.rtti.CType.Classdef` API. */
  var tdynamic: Null<CType>

  /** Use `Classdef.superClass:Null<PathParams>` in the `haxe.rtti.CType.Classdef` API. */
  var superClass: Null<PathParams>

  /** Use `Classdef.statics:Array<ClassField>` in the `haxe.rtti.CType.Classdef` API. */
  var statics: Array<ClassField>

  /** Use `Classdef.platforms:Platforms` in the `haxe.rtti.CType.Classdef` API. */
  var platforms: Platforms

  /** Use `Classdef.path:Path` in the `haxe.rtti.CType.Classdef` API. */
  var path: Path

  /** Use `Classdef.params:TypeParams` in the `haxe.rtti.CType.Classdef` API. */
  var params: TypeParams

  /** Use `Classdef.module:Path` in the `haxe.rtti.CType.Classdef` API. */
  var module: Path

  /** Use `Classdef.meta:MetaData` in the `haxe.rtti.CType.Classdef` API. */
  var meta: MetaData

  /** Use `Classdef.isPrivate:Bool` in the `haxe.rtti.CType.Classdef` API. */
  var isPrivate: Bool

  /** Use `Classdef.isInterface:Bool` in the `haxe.rtti.CType.Classdef` API. */
  var isInterface: Bool

  /** Use `Classdef.isFinal:Bool` in the `haxe.rtti.CType.Classdef` API. */
  var isFinal: Bool

  /** Use `Classdef.isExtern:Bool` in the `haxe.rtti.CType.Classdef` API. */
  var isExtern: Bool

  /** Use `Classdef.interfaces:Array<PathParams>` in the `haxe.rtti.CType.Classdef` API. */
  var interfaces: Array<PathParams>

  /** Use `Classdef.file:Null<String>` in the `haxe.rtti.CType.Classdef` API. */
  var file: Null<String>

  /** Use `Classdef.fields:Array<ClassField>` in the `haxe.rtti.CType.Classdef` API. */
  var fields: Array<ClassField>

  /** Use `Classdef.doc:Null<String>` in the `haxe.rtti.CType.Classdef` API. */
  var doc: Null<String>

}
