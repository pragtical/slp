import haxe.macro.Type.ClassType;

/** Represents a class type. */
class ClassType {

  /** Use `ClassType.superClass:Null<{t:Ref<ClassType>, params:Array<Type>}>` in the `haxe.macro.Type.ClassType` API. */
  var superClass: Null<{t:Ref<ClassType>, params:Array<Type>}>

  /** Use `ClassType.statics:Ref<Array<ClassField>>` in the `haxe.macro.Type.ClassType` API. */
  var statics: Ref<Array<ClassField>>

  /** Use `ClassType.pos:Position` in the `haxe.macro.Type.ClassType` API. */
  var pos: Position

  /** Use `ClassType.params:Array<TypeParameter>` in the `haxe.macro.Type.ClassType` API. */
  var params: Array<TypeParameter>

  /** Use `ClassType.pack:Array<String>` in the `haxe.macro.Type.ClassType` API. */
  var pack: Array<String>

  /** Use `ClassType.overrides:Array<Ref<ClassField>>` in the `haxe.macro.Type.ClassType` API. */
  var overrides: Array<Ref<ClassField>>

  /** Use `ClassType.name:String` in the `haxe.macro.Type.ClassType` API. */
  var name: String

  /** Use `ClassType.module:String` in the `haxe.macro.Type.ClassType` API. */
  var module: String

  /** Use `ClassType.meta:MetaAccess` in the `haxe.macro.Type.ClassType` API. */
  var meta: MetaAccess

  /** Use `ClassType.kind:ClassKind` in the `haxe.macro.Type.ClassType` API. */
  var kind: ClassKind

  /** Use `ClassType.isPrivate:Bool` in the `haxe.macro.Type.ClassType` API. */
  var isPrivate: Bool

  /** Use `ClassType.isInterface:Bool` in the `haxe.macro.Type.ClassType` API. */
  var isInterface: Bool

  /** Use `ClassType.isFinal:Bool` in the `haxe.macro.Type.ClassType` API. */
  var isFinal: Bool

  /** Use `ClassType.isExtern:Bool` in the `haxe.macro.Type.ClassType` API. */
  var isExtern: Bool

  /** Use `ClassType.isAbstract:Bool` in the `haxe.macro.Type.ClassType` API. */
  var isAbstract: Bool

  /** Use `ClassType.interfaces:Array<{t:Ref<ClassType>, params:Array<Type>}>` in the `haxe.macro.Type.ClassType` API. */
  var interfaces: Array<{t:Ref<ClassType>, params:Array<Type>}>

  /** Use `ClassType.init:Null<TypedExpr>` in the `haxe.macro.Type.ClassType` API. */
  var init: Null<TypedExpr>

  /** Use `ClassType.fields:Ref<Array<ClassField>>` in the `haxe.macro.Type.ClassType` API. */
  var fields: Ref<Array<ClassField>>

  /** Use `ClassType.exclude():Void` in the `haxe.macro.Type.ClassType` API. */
  function exclude(): Void

  /** Use `ClassType.doc:Null<String>` in the `haxe.macro.Type.ClassType` API. */
  var doc: Null<String>

  /** Use `ClassType.constructor:Null<Ref<ClassField>>` in the `haxe.macro.Type.ClassType` API. */
  var constructor: Null<Ref<ClassField>>

}
