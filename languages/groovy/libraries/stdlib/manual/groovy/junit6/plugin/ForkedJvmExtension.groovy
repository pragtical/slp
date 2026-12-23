import groovy.junit6.plugin.ForkedJvmExtension;

/** Use `groovy.junit6.plugin.ForkedJvmExtension` to access these members. */
class ForkedJvmExtension {

  /** Filters classpath (a File.pathSeparator-separated list) by dropping entries that match any of the supplied regular expressions via Matcher.find. Visible for testing. */
  static String filterClasspath(String classpath, List<Pattern> excludes);

  /** Runs the test body in this JVM when the forked-JVM flag is already set, or when neither the test method nor the test class carries ForkedJvm. Otherwise skips the invocation here and runs the same method in a child process, then rethrows or aborts according to the child's result file. */
  void interceptTestMethod(Invocation<Void> invocation, ReflectiveInvocationContext<Method> invocationContext, ExtensionContext extensionContext);

}
