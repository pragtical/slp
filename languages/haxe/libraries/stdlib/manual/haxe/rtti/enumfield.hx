import haxe.rtti.CType.EnumField;

/** The runtime enum constructor information. */
class EnumField {

  /** Use `EnumField.platforms:Platforms` in the `haxe.rtti.CType.EnumField` API. */
  var platforms: Platforms

  /** Use `EnumField.name:String` in the `haxe.rtti.CType.EnumField` API. */
  var name: String

  /** Use `EnumField.meta:MetaData` in the `haxe.rtti.CType.EnumField` API. */
  var meta: MetaData

  /** Use `EnumField.doc:String` in the `haxe.rtti.CType.EnumField` API. */
  var doc: String

  /** Use `EnumField.args:Null<Array<{t:CType, opt:Bool, name:String}>>` in the `haxe.rtti.CType.EnumField` API. */
  var args: Null<Array<{t:CType, opt:Bool, name:String}>>

}
