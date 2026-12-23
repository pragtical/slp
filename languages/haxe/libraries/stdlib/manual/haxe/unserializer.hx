import haxe.Unserializer;

/** The Unserializer class is the complement to the Serializer class. It parses a serialization String and creates objects from the contained data. */
class Unserializer {

  /** This value can be set to use custom type resolvers. */
  static var DEFAULT_RESOLVER: TypeResolver = new DefaultResolver()

  /** Unserializes v and returns the according value. */
  static function run(v:String): Dynamic

  /** Creates a new Unserializer instance, with its internal buffer initialized to buf. */
  function new(buf:String): Void

  /** Gets the type resolver of this Unserializer instance. */
  function getResolver(): TypeResolver

  /** Available on cs */
  function setResolver(r:TypeResolver): Void

  /** Available on lua, js, python, hl, macro, neko, java, flash, php, cpp */
  function setResolver(r:Null<TypeResolver>): Void

  /** Unserializes the next part of this Unserializer instance and returns the according value. */
  function unserialize(): Dynamic

}
