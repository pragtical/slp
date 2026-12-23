import groovy.junit5.plugin.JUnit5Runner;

/** Use `groovy.junit5.plugin.JUnit5Runner` to access these members. */
class JUnit5Runner {

  /** Utility method to check via reflection if the parsed class appears to be a JUnit5 test, i.e. checks whether it appears to be using the relevant annotations. */
  boolean canRun(Class<?> scriptClass, GroovyClassLoader loader);

  /** Utility method to run a JUnit 5 test. */
  Object run(Class<?> scriptClass, GroovyClassLoader loader);

}
