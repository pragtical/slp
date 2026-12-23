import groovy.toml.TomlBuilder;

/** Use `groovy.toml.TomlBuilder` to access these members. */
class TomlBuilder {

  /** A closure passed to a TOML builder will create a root TOML object */
  Object call(Closure c);

  /** A collection and closure passed to a TOML builder will create a root TOML array applying the closure to each object in the collection */
  Object call(Iterable coll, Closure c);

  /** Varargs elements as arguments to the TOML builder create a root TOML array */
  Object call(Object args);

  /** Delegates to call(Iterable, Closure) for collection inputs. */
  Object call(Collection coll, Closure c);

  /** A list of elements as arguments to the TOML builder creates a root TOML array */
  Object call(List l);

  /** Named arguments can be passed to the TOML builder instance to create a root TOML object */
  Object call(Map m);

  /** Returns the current root structure managed by this builder. */
  Object getContent();

  /** A method call on the TOML builder instance will create a root object with only one key whose name is the name of the method being called. This method takes as arguments: */
  Object invokeMethod(String name, Object args);

  /** Serializes the internal data structure built with the builder to a conformant TOML payload string */
  String toString();

  /** Serializes a typed object to a TOML string using Jackson databinding. Supports @JsonProperty and @JsonFormat annotations. */
  static String toToml(Object object);

  /** The TOML builder implements the Writable interface, so that it can serialize its TOML payload to a writer. */
  Writer writeTo(Writer out);

}
