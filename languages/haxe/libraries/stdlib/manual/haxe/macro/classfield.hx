import haxe.macro.Type.ClassField;

/** Represents a class field. */
class ClassField {

  /** Use `ClassField.type:Type` in the `haxe.macro.Type.ClassField` API. */
  var type: Type

  /** Use `ClassField.pos:Position` in the `haxe.macro.Type.ClassField` API. */
  var pos: Position

  /** Use `ClassField.params:Array<TypeParameter>` in the `haxe.macro.Type.ClassField` API. */
  var params: Array<TypeParameter>

  /** Use `ClassField.overloads:Ref<Array<ClassField>>` in the `haxe.macro.Type.ClassField` API. */
  var overloads: Ref<Array<ClassField>>

  /** Use `ClassField.name:String` in the `haxe.macro.Type.ClassField` API. */
  var name: String

  /** Use `ClassField.meta:MetaAccess` in the `haxe.macro.Type.ClassField` API. */
  var meta: MetaAccess

  /** Use `ClassField.kind:FieldKind` in the `haxe.macro.Type.ClassField` API. */
  var kind: FieldKind

  /** Use `ClassField.isPublic:Bool` in the `haxe.macro.Type.ClassField` API. */
  var isPublic: Bool

  /** Use `ClassField.isFinal:Bool` in the `haxe.macro.Type.ClassField` API. */
  var isFinal: Bool

  /** Use `ClassField.isExtern:Bool` in the `haxe.macro.Type.ClassField` API. */
  var isExtern: Bool

  /** Use `ClassField.isAbstract:Bool` in the `haxe.macro.Type.ClassField` API. */
  var isAbstract: Bool

  /** Use `ClassField.expr():Null<TypedExpr>` in the `haxe.macro.Type.ClassField` API. */
  function expr(): Null<TypedExpr>

  /** Use `ClassField.doc:Null<String>` in the `haxe.macro.Type.ClassField` API. */
  var doc: Null<String>

}
