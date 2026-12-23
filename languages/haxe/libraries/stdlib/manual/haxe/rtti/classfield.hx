import haxe.rtti.CType.ClassField;

/** The runtime class field information. */
class ClassField {

  /** Use `ClassField.type:CType` in the `haxe.rtti.CType.ClassField` API. */
  var type: CType

  /** Use `ClassField.set:Rights` in the `haxe.rtti.CType.ClassField` API. */
  var set: Rights

  /** Use `ClassField.platforms:Platforms` in the `haxe.rtti.CType.ClassField` API. */
  var platforms: Platforms

  /** Use `ClassField.params:TypeParams` in the `haxe.rtti.CType.ClassField` API. */
  var params: TypeParams

  /** Use `ClassField.overloads:Null<Array<ClassField>>` in the `haxe.rtti.CType.ClassField` API. */
  var overloads: Null<Array<ClassField>>

  /** Use `ClassField.name:String` in the `haxe.rtti.CType.ClassField` API. */
  var name: String

  /** Use `ClassField.meta:MetaData` in the `haxe.rtti.CType.ClassField` API. */
  var meta: MetaData

  /** Use `ClassField.line:Null<Int>` in the `haxe.rtti.CType.ClassField` API. */
  var line: Null<Int>

  /** Use `ClassField.isPublic:Bool` in the `haxe.rtti.CType.ClassField` API. */
  var isPublic: Bool

  /** Use `ClassField.isOverride:Bool` in the `haxe.rtti.CType.ClassField` API. */
  var isOverride: Bool

  /** Use `ClassField.isFinal:Bool` in the `haxe.rtti.CType.ClassField` API. */
  var isFinal: Bool

  /** Use `ClassField.get:Rights` in the `haxe.rtti.CType.ClassField` API. */
  var get: Rights

  /** Use `ClassField.expr:Null<String>` in the `haxe.rtti.CType.ClassField` API. */
  var expr: Null<String>

  /** Use `ClassField.doc:Null<String>` in the `haxe.rtti.CType.ClassField` API. */
  var doc: Null<String>

}
