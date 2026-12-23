import groovy.cli.picocli.CliBuilder;

/** Use `groovy.cli.picocli.CliBuilder` to access these members. */
class CliBuilder {

  /** Internal method: Detect option specification method calls. */
  Object invokeMethod(String name, Object args);

  /** Internal method: How to create an OptionSpec from the specification. */
  OptionSpec option(Object shortname, Map details, Object description);

  /** Defines an option with an explicit value type using the dynamic builder API. */
  <T> TypedOption<T> option(Map args, Class<T> type, String description);

  /** Make options accessible from command line args with parser. Returns null on bad command lines after displaying usage message. */
  OptionAccessor parse(Object args);

  /** Given an instance containing members with annotations, derive the options specification. */
  <T> T parseFromInstance(T optionInstance, Object args);

  /** Given an interface containing members with annotations, derive the options specification. */
  <T> T parseFromSpec(Class<T> optionsClass, String[] args);

  /** Sets the expandArgumentFiles property on this CliBuilder and on the parser used by the underlying library. */
  void setExpandArgumentFiles(boolean expand);

  /** Sets the footer property on this CliBuilder and on the usageMessage used by the underlying library. */
  void setFooter(String footer);

  /** Sets the header property on this CliBuilder and the description on the usageMessage used by the underlying library. */
  void setHeader(String header);

  /** Sets the posix property on this CliBuilder and the posixClusteredShortOptionsAllowed property on the parser used by the underlying library. */
  void setPosix(Boolean posix);

  /** Sets the stopAtNonOption property on this CliBuilder and the stopAtPositional property on the parser used by the underlying library. */
  void setStopAtNonOption(boolean stopAtNonOption);

  /** Sets the usage property on this CliBuilder and the customSynopsis on the usageMessage used by the underlying library. */
  void setUsage(String usage);

  /** Sets the width property on this CliBuilder and on the usageMessage used by the underlying library. */
  void setWidth(int width);

  /** For backwards compatibility reasons, if a custom writer is set, this sets both the writer and the errorWriter to the specified writer. */
  void setWriter(PrintWriter writer);

  /** Prints the usage message with the specified header, footer and width to the specified writer (default: System.out). */
  void usage();

}
