import haxe.Serializer;
/** The Serializer class can be used to encode values and objects into a `String`, from which the `Unserializer` class can recreate the original representation. */
class Serializer {

  /** Determines whether this `Serializer` instance uses object caching. */
  var useCache: Bool

  /** Determines whether this `Serializer` instance serializes enum values using their index instead of their constructor name. */
  var useEnumIndex: Bool
}
