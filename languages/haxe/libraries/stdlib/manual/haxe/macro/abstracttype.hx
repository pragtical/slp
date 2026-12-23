import haxe.macro.Type.AbstractType;

/** Represents an abstract type. */
class AbstractType {

  /** Use `AbstractType.unops:Array<{postFix:Bool, op:Unop, field:ClassField}>` in the `haxe.macro.Type.AbstractType` API. */
  var unops: Array<{postFix:Bool, op:Unop, field:ClassField}>

  /** Use `AbstractType.type:Type` in the `haxe.macro.Type.AbstractType` API. */
  var type: Type

  /** Use `AbstractType.to:Array<{t:Type, field:Null<ClassField>}>` in the `haxe.macro.Type.AbstractType` API. */
  var to: Array<{t:Type, field:Null<ClassField>}>

  /** Use `AbstractType.resolveWrite:Null<ClassField>` in the `haxe.macro.Type.AbstractType` API. */
  var resolveWrite: Null<ClassField>

  /** Use `AbstractType.resolve:Null<ClassField>` in the `haxe.macro.Type.AbstractType` API. */
  var resolve: Null<ClassField>

  /** Use `AbstractType.pos:Position` in the `haxe.macro.Type.AbstractType` API. */
  var pos: Position

  /** Use `AbstractType.params:Array<TypeParameter>` in the `haxe.macro.Type.AbstractType` API. */
  var params: Array<TypeParameter>

  /** Use `AbstractType.pack:Array<String>` in the `haxe.macro.Type.AbstractType` API. */
  var pack: Array<String>

  /** Use `AbstractType.name:String` in the `haxe.macro.Type.AbstractType` API. */
  var name: String

  /** Use `AbstractType.module:String` in the `haxe.macro.Type.AbstractType` API. */
  var module: String

  /** Use `AbstractType.meta:MetaAccess` in the `haxe.macro.Type.AbstractType` API. */
  var meta: MetaAccess

  /** Use `AbstractType.isPrivate:Bool` in the `haxe.macro.Type.AbstractType` API. */
  var isPrivate: Bool

  /** Use `AbstractType.isExtern:Bool` in the `haxe.macro.Type.AbstractType` API. */
  var isExtern: Bool

  /** Use `AbstractType.impl:Null<Ref<ClassType>>` in the `haxe.macro.Type.AbstractType` API. */
  var impl: Null<Ref<ClassType>>

  /** Use `AbstractType.from:Array<{t:Type, field:Null<ClassField>}>` in the `haxe.macro.Type.AbstractType` API. */
  var from: Array<{t:Type, field:Null<ClassField>}>

  /** Use `AbstractType.exclude():Void` in the `haxe.macro.Type.AbstractType` API. */
  function exclude(): Void

  /** Use `AbstractType.doc:Null<String>` in the `haxe.macro.Type.AbstractType` API. */
  var doc: Null<String>

  /** Use `AbstractType.binops:Array<{op:Binop, field:ClassField}>` in the `haxe.macro.Type.AbstractType` API. */
  var binops: Array<{op:Binop, field:ClassField}>

  /** Use `AbstractType.array:Array<ClassField>` in the `haxe.macro.Type.AbstractType` API. */
  var array: Array<ClassField>

}
