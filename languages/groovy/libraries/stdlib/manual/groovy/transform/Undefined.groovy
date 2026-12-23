import groovy.transform.Undefined;

/** Use `groovy.transform.Undefined` to access these members. */
class Undefined {

  /** Tests whether the supplied string is the undefined sentinel. */
  static boolean isUndefined(String other);

  /** Tests whether the supplied class node is the undefined class sentinel. */
  static boolean isUndefined(ClassNode other);

  /** Tests whether the supplied class node is the undefined exception sentinel. */
  static boolean isUndefinedException(ClassNode other);

}
