/** The Haxe Reflection API allows retrieval of type information at runtime. */
class Type {

  /** Returns the enum of enum instance `o`. */
  static function getEnum(o:EnumValue): Null<Enum<Dynamic>>

  /** Returns the super-class of class `c`. */
  static function getSuperClass(c:Class<Dynamic>): Null<Class<Dynamic>>

  /** Returns the name of class `c`, including its path. */
  static function getClassName(c:Class<Dynamic>): String

  /** Returns the name of enum `e`, including its path. */
  static function getEnumName(e:Enum<Dynamic>): String

  /** Resolves a class by name. */
  static function resolveClass(name:String): Null<Class<Dynamic>>

  /** Resolves an enum by name. */
  static function resolveEnum(name:String): Null<Enum<Dynamic>>

  /** Returns a list of the instance fields of class `c`, including inherited fields. */
  static function getInstanceFields(c:Class<Dynamic>): Array<String>

  /** Returns a list of static fields of class `c`. */
  static function getClassFields(c:Class<Dynamic>): Array<String>

  /** Returns a list of the names of all constructors of enum `e`. */
  static function getEnumConstructs(e:Enum<Dynamic>): Array<String>

  /** Returns the runtime type of value `v`. */
  static function typeof(v:Dynamic): ValueType

  /** Returns the constructor name of enum instance `e`. */
  static function enumConstructor(e:EnumValue): String

  /** Returns a list of the constructor arguments of enum instance `e`. */
  static function enumParameters(e:EnumValue): Array<Dynamic>

  /** Returns the index of enum instance `e`. */
  static function enumIndex(e:EnumValue): Int
}
