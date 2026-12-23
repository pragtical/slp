import groovy.junit6.plugin.GroovyConditionExtension;

/** Use `groovy.junit6.plugin.GroovyConditionExtension` to access these members. */
class GroovyConditionExtension {

  /** Evaluates the Groovy condition annotations attached to the current JUnit element. */
  @OverrideConditionEvaluationResult evaluateExecutionCondition(ExtensionContext context);

}
