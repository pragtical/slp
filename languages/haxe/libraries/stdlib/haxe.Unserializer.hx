import haxe.Unserializer;
/** The `Unserializer` class is the complement to the `Serializer` class. It parses a serialization `String` and creates objects from the contained data. */
class Unserializer {

  /** This value can be set to use custom type resolvers. */
  static var DEFAULT_RESOLVER: TypeResolver

  /** Unserializes the next part of `this` Unserializer instance and returns the according value. */
  function unserialize(): Dynamic

  /** Unserializes `v` and returns the according value. */
  static function run(v:String): Dynamic
}
