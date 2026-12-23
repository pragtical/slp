import groovy.console.ui.OutputTransforms;

/** Use `groovy.console.ui.OutputTransforms` to access these members. */
class OutputTransforms {

  /** Loads user-defined and built-in output transforms. */
  static List<Closure> loadOutputTransforms();

  /** Applies the configured transforms until one returns a non-null value. */
  static Object transformResult(Object base, List<Closure> transforms);

}
