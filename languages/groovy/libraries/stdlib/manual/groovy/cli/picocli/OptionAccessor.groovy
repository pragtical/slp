import groovy.cli.picocli.OptionAccessor;

/** Use `groovy.cli.picocli.OptionAccessor` to access these members. */
class OptionAccessor {

  /** Returns the remaining positional arguments. */
  List<String> arguments();

  /** Returns the converted default value for a named option. */
  <T> T defaultValue(String name);

  /** Returns the value of the specified typed option using subscript syntax. */
  <T> T getAt(TypedOption<T> typedOption);

  /** Returns the value of the specified typed option using subscript syntax. */
  <T> T getAt(TypedOption<T> typedOption, T defaultValue);

  /** Returns properties collected for a map-style option. */
  Properties getOptionProperties(String name);

  /** Returns the value of the specified typed option. */
  <T> T getOptionValue(TypedOption<T> typedOption);

  /** Returns the value of the specified typed option. */
  <T> T getOptionValue(TypedOption<T> typedOption, T defaultValue);

  /** Resolves dynamic property lookups to parsed option values, defaults, or multi-value views. */
  Object getProperty(String name);

  /** Checks whether the specified typed option was matched. */
  boolean hasOption(TypedOption typedOption);

  /** Provides limited Apache Commons CLI compatibility by delegating selected method calls to the underlying parse result. */
  Object invokeMethod(String name, Object args);

}
