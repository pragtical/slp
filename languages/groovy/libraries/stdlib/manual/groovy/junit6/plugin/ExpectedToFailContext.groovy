import groovy.junit6.plugin.ExpectedToFailContext;

/** Use `groovy.junit6.plugin.ExpectedToFailContext` to access these members. */
class ExpectedToFailContext {

  /** Returns the cause taken from the exception at construction. May be null. */
  Throwable getCause();

  /** Returns the exception this context was built from. */
  Throwable getEx();

  /** Returns the message taken from the exception at construction. May be null. */
  String getMessage();

}
