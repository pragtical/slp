import haxe.EnumTools.EnumValueTools;

/** This class provides advanced methods on enum values. It is ideally used with using EnumValueTools and then acts as an extension to the EnumValue types. */
class EnumValueTools {

  /** Recursively compares two enum instances a and b by value. */
  static function equals<T>(a:T, b:T): Bool

  /** Returns the index of enum instance e. */
  static function getIndex(e:EnumValue): Int

  /** Returns the constructor name of enum instance e. */
  static function getName(e:EnumValue): String

  /** Returns a list of the constructor arguments of enum instance e. */
  static function getParameters(e:EnumValue): Array<Dynamic>

}
