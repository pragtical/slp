import haxe.Json;
/** Cross-platform JSON API: it will automatically use the optimized native API if available. Use `-D haxeJSON` to force usage of the Haxe implementation even if a native API is found: This will provide extra encoding (but not decoding) features such as enums (replaced by their index) and StringMaps. */
class Json {

  /** Parses given JSON-encoded `text` and returns the resulting object. */
  static function parse(text:String): Dynamic

  /** Encodes the given `value` and returns the resulting JSON string. */
  static function stringify(value:Dynamic, ?replacer:(key:Dynamic, value:Dynamic) -> Dynamic, ?space:String): String
}
