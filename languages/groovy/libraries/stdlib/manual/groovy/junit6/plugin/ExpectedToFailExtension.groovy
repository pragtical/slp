import groovy.junit6.plugin.ExpectedToFailExtension;

/** Use `groovy.junit6.plugin.ExpectedToFailExtension` to access these members. */
class ExpectedToFailExtension {

  /** Runs the test and inverts its outcome when ExpectedToFail applies to the method or the test class. A missing annotation, or the child-JVM deferral property, proceeds without inversion. In the parent JVM, a ForkedJvm annotation on the method or class records that this interceptor will invert so the child does not. A org.opentest4j.TestAbortedException is rethrown. Any other throwable, or a normal return, is checked against the annotation's type, exception, and closure predicate: a match is swallowed and a pass or a mismatch becomes an assertion error. */
  void interceptTestMethod(Invocation<Void> invocation, ReflectiveInvocationContext<Method> invocationContext, ExtensionContext extensionContext);

}
