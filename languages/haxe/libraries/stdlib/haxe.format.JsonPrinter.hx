import haxe.format.JsonPrinter;
/** An implementation of JSON printer in Haxe. */
class JsonPrinter {

  /** Encodes `o`'s value and returns the resulting JSON string. */
  static function print(o:Dynamic, ?replacer:(key:Dynamic, value:Dynamic) -> Dynamic, ?space:String): String
}
