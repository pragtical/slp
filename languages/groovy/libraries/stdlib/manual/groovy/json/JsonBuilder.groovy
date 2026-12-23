import groovy.json.JsonBuilder;

/** Use `groovy.json.JsonBuilder` to access these members. */
class JsonBuilder {

  /** A closure passed to a JSON builder will create a root JSON object */
  Object call(Closure c);

  /** A collection and closure passed to a JSON builder will create a root JSON array applying the closure to each object in the collection */
  Object call(Iterable coll, Closure c);

  /** Varargs elements as arguments to the JSON builder create a root JSON array */
  Object call(Object args);

  /** Delegates to call(Iterable, Closure) */
  Object call(Collection coll, Closure c);

  /** A list of elements as arguments to the JSON builder creates a root JSON array */
  Object call(List l);

  /** Named arguments can be passed to the JSON builder instance to create a root JSON object */
  Object call(Map m);

  /** Returns the current root JSON structure managed by this builder. */
  Object getContent();

  /** A method call on the JSON builder instance will create a root object with only one key whose name is the name of the method being called. This method takes as arguments: */
  Object invokeMethod(String name, Object args);

  /** Pretty-prints and formats the JSON payload. */
  String toPrettyString();

  /** Serializes the internal data structure built with the builder to a conformant JSON payload string */
  String toString();

  /** The JSON builder implements the Writable interface, so that you can have the builder serialize itself the JSON payload to a writer. */
  Writer writeTo(Writer out);

}
