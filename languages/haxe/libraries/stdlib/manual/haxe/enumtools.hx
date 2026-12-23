import haxe.EnumTools;

/** This class provides advanced methods on enums. It is ideally used with using EnumTools and then acts as an extension to the enum types. */
class EnumTools {

  /** Returns a list of all constructors of enum e that require no arguments. */
  static function createAll<T>(e:Enum<T>): Array<T>

  /** Creates an instance of enum e by calling its constructor number index with arguments params. */
  static function createByIndex<T>(e:Enum<T>, index:Int, ?params:Array<Dynamic>): T

  /** Creates an instance of enum e by calling its constructor constr with arguments params. */
  static function createByName<T>(e:Enum<T>, constr:String, ?params:Array<Dynamic>): T

  /** Returns a list of the names of all constructors of enum e. */
  static function getConstructors<T>(e:Enum<T>): Array<String>

  /** Returns the name of enum e, including its path. */
  static function getName<T>(e:Enum<T>): String

}
