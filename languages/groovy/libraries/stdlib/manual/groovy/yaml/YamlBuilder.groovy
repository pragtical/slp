import groovy.yaml.YamlBuilder;

/** Use `groovy.yaml.YamlBuilder` to access these members. */
class YamlBuilder {

  /** A closure passed to a YAML builder will create a root YAML object */
  Object call(Closure c);

  /** A collection and closure passed to a YAML builder will create a root YAML array applying the closure to each object in the collection */
  Object call(Iterable coll, Closure c);

  /** Varargs elements as arguments to the YAML builder create a root YAML array */
  Object call(Object args);

  /** Delegates to call(Iterable, Closure) for collection inputs. */
  Object call(Collection coll, Closure c);

  /** A list of elements as arguments to the YAML builder creates a root YAML array */
  Object call(List l);

  /** Named arguments can be passed to the YAML builder instance to create a root YAML object */
  Object call(Map m);

  /** Returns the current root structure managed by this builder. */
  Object getContent();

  /** A method call on the YAML builder instance will create a root object with only one key whose name is the name of the method being called. This method takes as arguments: */
  Object invokeMethod(String name, Object args);

  /** Serializes the internal data structure built with the builder to a conformant YAML payload string */
  String toString();

  /** Serializes a typed object to a YAML string using Jackson databinding. Supports @JsonProperty and @JsonFormat annotations. */
  static String toYaml(Object object);

  /** The YAML builder implements the Writable interface, so that you can have the builder serialize itself the YAML payload to a writer. */
  Writer writeTo(Writer out);

}
