import groovy.cli.commons.OptionAccessor;

/** Use `groovy.cli.commons.OptionAccessor` to access these members. */
class OptionAccessor {

  /** Returns the remaining non-option arguments. */
  List<String> arguments();

  /** Returns the converted default value for the named option. */
  <T> T defaultValue(String name);

  /** Returns the typed value for the supplied option using subscript syntax. */
  <T> T getAt(TypedOption<T> typedOption);

  /** Returns the typed value for the supplied option using subscript syntax, falling back to the given default. */
  <T> T getAt(TypedOption<T> typedOption, T defaultValue);

  /** Returns the typed value for the supplied option. */
  <T> T getOptionValue(TypedOption<T> typedOption);

  /** Returns the typed value for the supplied option, falling back to the given default. */
  <T> T getOptionValue(TypedOption<T> typedOption, T defaultValue);

  /** Supports property-style access to option values and flags. */
  Object getProperty(String name);

  /** Checks whether the supplied typed option was specified. */
  boolean hasOption(TypedOption typedOption);

  /** Delegates unknown method calls to the underlying CommandLine. */
  Object invokeMethod(String name, Object args);

}
