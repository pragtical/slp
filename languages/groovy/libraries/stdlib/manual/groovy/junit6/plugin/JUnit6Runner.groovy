import groovy.junit6.plugin.JUnit6Runner;

/** Use `groovy.junit6.plugin.JUnit6Runner` to access these members. */
class JUnit6Runner {

  /** Utility method to check via reflection if the parsed class appears to be a JUnit Jupiter test, i.e. checks whether it appears to be using the relevant annotations. */
  boolean canRun(Class<?> scriptClass, GroovyClassLoader loader);

  /** Utility method to run a JUnit 6 test. */
  Object run(Class<?> scriptClass, GroovyClassLoader loader);

}
