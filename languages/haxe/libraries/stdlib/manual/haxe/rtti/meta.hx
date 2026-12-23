import haxe.rtti.Meta;

/** An API to access classes and enums metadata at runtime. */
class Meta {

  /** Returns the metadata that were declared for the given class fields or enum constructors */
  static function getFields(t:Dynamic): Dynamic<Dynamic<Array<Dynamic>>>

  /** Returns the metadata that were declared for the given class static fields */
  static function getStatics(t:Dynamic): Dynamic<Dynamic<Array<Dynamic>>>

  /** Returns the metadata that were declared for the given type (class or enum) */
  static function getType(t:Dynamic): Dynamic<Array<Dynamic>>

}
