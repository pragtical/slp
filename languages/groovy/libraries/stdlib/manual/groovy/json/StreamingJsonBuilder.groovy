import groovy.json.StreamingJsonBuilder;

/** Use `groovy.json.StreamingJsonBuilder` to access these members. */
class StreamingJsonBuilder {

  /** A closure passed to a JSON builder will create a root JSON object */
  Object call(@DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** A collection and closure passed to a JSON builder will create a root JSON array applying the closure to each object in the collection */
  Object call(Iterable coll, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** Varargs elements as arguments to the JSON builder create a root JSON array */
  Object call(Object args);

  /** The empty args call will create a key whose value will be an empty JSON object: */
  void call(String name);

  /** A name and a closure passed to a JSON builder will create a key with a JSON object */
  void call(String name, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** A name, a collection and closure passed to a JSON builder will create a root JSON array applying the closure to each object in the collection */
  void call(String name, Iterable coll, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** Delegates to call(String, Iterable, Closure) */
  void call(String name, Collection coll, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** If you use named arguments and a closure as last argument, the key/value pairs of the map (as named arguments) and the key/value pairs represented in the closure will be merged together — the closure properties overriding the map key/values in case the same key is used. */
  void call(String name, Map map, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure callable);

  /** Delegates to call(Iterable, Closure) */
  Object call(Collection coll, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** A list of elements as arguments to the JSON builder creates a root JSON array */
  Object call(List l);

  /** Named arguments can be passed to the JSON builder instance to create a root JSON object */
  Object call(Map m);

  /** A method call on the JSON builder instance will create a root object with only one key whose name is the name of the method being called. This method takes as arguments: */
  Object invokeMethod(String name, Object args);

  /** Writes an unescaped value. Note: can cause invalid JSON if passed JSON is invalid */
  void call(String name, JsonUnescaped json);

  /** Writes the name and another JSON object */
  void call(String name, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure value);

  /** Writes the given Writable as the value of the given attribute name */
  void call(String name, Writable json);

  /** Writes the name and a JSON array */
  void call(String name, Object array);

  /** Writes the name and value of a JSON attribute */
  void call(String name, Object value, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure callable);

  /** Writes the name and a JSON array */
  void call(String name, List<Object> list);

  /** Clones a closure, assigns this delegate model, and writes its JSON content. */
  static void cloneDelegateAndGetContent(Writer w, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c);

  /** Clones a closure, assigns this delegate model, and writes its JSON content. */
  static void cloneDelegateAndGetContent(Writer w, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c, boolean first);

  /** Curries an object into a closure, assigns this delegate model, and writes its JSON content. */
  static void curryDelegateAndGetContent(Writer w, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c, Object o);

  /** Curries an object into a closure, assigns this delegate model, and writes its JSON content. */
  static void curryDelegateAndGetContent(Writer w, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure c, Object o, boolean first);

  /** Call `StreamingJsonBuilder.getWriter()`. */
  Writer getWriter();

  /** Indicates whether the supplied arguments represent a collection and closure pair. */
  static boolean isCollectionWithClosure(Object[] args);

  /** Writes a JSON array by applying a closure to each element in the collection. */
  static Object writeCollectionWithClosure(Writer writer, Collection coll, @DelegatesTo(value = StreamingJsonDelegate.class, strategy = Closure.DELEGATE_FIRST)Closure closure);

}
