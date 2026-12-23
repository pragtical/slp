import groovy.json.JsonDelegate;

/** Use `groovy.json.JsonDelegate` to access these members. */
class JsonDelegate {

  /** Factory method for creating JsonDelegates from closures. */
  static Map<String, Object> cloneDelegateAndGetContent(Closure<?> c);

  /** Factory method for creating JsonDelegates from closures currying an object argument. */
  static Map<String, Object> curryDelegateAndGetContent(Closure<?> c, Object o);

  /** Returns the JSON object content accumulated by this delegate. */
  Map<String, Object> getContent();

  /** Intercepts calls for setting a key and value for a JSON object */
  Object invokeMethod(String name, Object args);

}
