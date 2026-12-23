import haxe.EnumTools;
/** This class provides advanced methods on enums. It is ideally used with `using EnumTools` and then acts as an [extension](https://haxe.org/manual/lf-static-extension.html) to the `enum` types. */
class EnumTools {

  /** Returns the constructor name of enum instance `e`. */
  static function getName(e:EnumValue): String

  /** Returns a list of the constructor arguments of enum instance `e`. */
  static function getParameters(e:EnumValue): Array<Dynamic>

  /** Returns the index of enum instance `e`. */
  static function getIndex(e:EnumValue): Int
}
