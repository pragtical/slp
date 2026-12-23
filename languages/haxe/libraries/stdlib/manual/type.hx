/** The Haxe Reflection API allows retrieval of type information at runtime. */
class Type {

  /** Returns a list of all constructors of enum e that require no arguments. */
  static function allEnums<T>(e:Enum<T>): Array<T>

  /** Creates an instance of class cl. */
  static function createEmptyInstance<T>(cl:Class<T>): T

  /** Creates an instance of enum e by calling its constructor constr with arguments params. */
  static function createEnum<T>(e:Enum<T>, constr:String, ?params:Array<Dynamic>): T

  /** Creates an instance of enum e by calling its constructor number index with arguments params. */
  static function createEnumIndex<T>(e:Enum<T>, index:Int, ?params:Array<Dynamic>): T

  /** Creates an instance of class cl, using args as arguments to the class constructor. */
  static function createInstance<T>(cl:Class<T>, args:Array<Dynamic>): T

  /** Returns the constructor name of enum instance e. */
  static function enumConstructor(e:EnumValue): String

  /** Recursively compares two enum instances a and b by value. */
  static function enumEq<T>(a:T, b:T): Bool

  /** Returns the index of enum instance e. */
  static function enumIndex(e:EnumValue): Int

  /** Returns a list of the constructor arguments of enum instance e. */
  static function enumParameters(e:EnumValue): Array<Dynamic>

  /** Returns the class of o, if o is a class instance. */
  static function getClass<T>(o:T): Class<T>

  /** Returns a list of static fields of class c. */
  static function getClassFields(c:Class<Dynamic>): Array<String>

  /** Returns the name of class c, including its path. */
  static function getClassName(c:Class<Dynamic>): String

  /** Returns the enum of enum instance o. */
  static function getEnum(o:EnumValue): Enum<Dynamic>

  /** Returns a list of the names of all constructors of enum e. */
  static function getEnumConstructs(e:Enum<Dynamic>): Array<String>

  /** Returns the name of enum e, including its path. */
  static function getEnumName(e:Enum<Dynamic>): String

  /** Returns a list of the instance fields of class c, including inherited fields. */
  static function getInstanceFields(c:Class<Dynamic>): Array<String>

  /** Returns the super-class of class c. */
  static function getSuperClass(c:Class<Dynamic>): Class<Dynamic>

  /** Resolves a class by name. */
  static function resolveClass(name:String): Class<Dynamic>

  /** Resolves an enum by name. */
  static function resolveEnum(name:String): Enum<Dynamic>

  /** Returns the runtime type of value v. */
  static function typeof(v:Dynamic): ValueType

}
