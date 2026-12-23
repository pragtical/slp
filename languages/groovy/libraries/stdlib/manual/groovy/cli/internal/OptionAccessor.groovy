import groovy.cli.internal.OptionAccessor;

/** Use `groovy.cli.internal.OptionAccessor` to access these members. */
class OptionAccessor {

  /** Returns the unmatched positional arguments. */
  List<String> arguments();

  /** Returns the typed default value for the named option. */
  <T> T defaultValue(String name);

  /** Returns the value of the specified typed option using subscript notation semantics. */
  <T> T getAt(TypedOption<T> typedOption);

  /** Returns the value of the specified typed option using subscript notation semantics. */
  <T> T getAt(TypedOption<T> typedOption, T defaultValue);

  /** Returns key/value pairs for the named option as Properties. */
  Properties getOptionProperties(String name);

  /** Returns the value of the specified typed option. */
  <T> T getOptionValue(TypedOption<T> typedOption);

  /** Returns the value of the specified typed option, falling back to the supplied default. */
  <T> T getOptionValue(TypedOption<T> typedOption, T defaultValue);

  /** Resolves dynamic property access against matched or defaulted options. */
  Object getProperty(String name);

  /** Checks whether the specified option was matched. */
  boolean hasOption(TypedOption typedOption);

  /** Delegates selected dynamic method calls to the underlying parse result. */
  Object invokeMethod(String name, Object args);

}
