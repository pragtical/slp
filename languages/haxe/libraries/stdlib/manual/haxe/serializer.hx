import haxe.Serializer;

/** The Serializer class can be used to encode values and objects into a String, from which the Unserializer class can recreate the original representation. */
class Serializer {

  /** If the values you are serializing can contain circular references or objects repetitions, you should set USE_CACHE to true to prevent infinite loops. */
  static var USE_CACHE: Bool = false

  /** Use constructor indexes for enums instead of names. */
  static var USE_ENUM_INDEX: Bool = false

  /** Serializes v and returns the String representation. */
  static function run(v:Dynamic): String

  /** Creates a new Serializer instance. */
  function new(): Void

  /** The individual cache setting for this Serializer instance. */
  var useCache: Bool

  /** The individual enum index setting for this Serializer instance. */
  var useEnumIndex: Bool

  /** Serializes v. */
  function serialize(v:Dynamic): Void

  /** Use `Serializer.serializeException(e:Dynamic):Void` in the `haxe.Serializer` API. */
  function serializeException(e:Dynamic): Void

  /** Return the String representation of this Serializer. */
  function toString(): String

}
