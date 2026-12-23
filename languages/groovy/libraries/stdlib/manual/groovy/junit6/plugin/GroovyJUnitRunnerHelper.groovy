import groovy.junit6.plugin.GroovyJUnitRunnerHelper;

/** Use `groovy.junit6.plugin.GroovyJUnitRunnerHelper` to access these members. */
class GroovyJUnitRunnerHelper {

  /** Executes the supplied test class and returns the first failure, if any. */
  @SuppressWarnings(value="Println")static Throwable execute(Class testClass);

}
