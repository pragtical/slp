import groovy.cli.commons.CliBuilder;

/** Use `groovy.cli.commons.CliBuilder` to access these members. */
class CliBuilder {

  /** Adds options declared with Option annotations to this builder. */
  void addOptionsFromAnnotations(Class optionClass, boolean namesAreSetters);

  /** Normalizes DSL option details into Commons CLI-compatible values. */
  static Map adjustDetails(Map m);

  /** Expands @file arguments using command argument file semantics. */
  static Object expandArgumentFiles(Object args);

  /** Internal method: Detect option specification method calls. */
  Object invokeMethod(String name, Object args);

  /** Internal method: How to create an option from the specification. */
  Option option(Object shortname, Map details, Object info);

  /** Creates and registers a typed option definition. */
  <T> TypedOption<T> option(Map args, Class<T> type, String description);

  /** Make options accessible from command line args with parser. Returns null on bad command lines after displaying usage message. */
  OptionAccessor parse(Object args);

  /** Given an instance containing members with annotations, derive the options specification. */
  <T> T parseFromInstance(T optionInstance, Object args);

  /** Given an interface containing members with annotations, derive the options specification. */
  <T> T parseFromSpec(Class<T> optionsClass, String[] args);

  /** Applies parsed option values to an annotated target object or map. */
  Object setOptionsFromAnnotations(Object cli, Class optionClass, Object t, boolean namesAreSetters);

  /** Print the usage message with writer (default: System.out) and formatter (default: HelpFormatter) */
  void usage();

}
