import groovy.lang.IncorrectClosureArgumentsException;

/** Use `groovy.lang.IncorrectClosureArgumentsException` to access these members. */
class IncorrectClosureArgumentsException {

  /** Returns the supplied arguments. */
  Object getArguments();

  /** Returns the target closure. */
  Closure getClosure();

  /** Returns the expected parameter types. */
  Class[] getExpected();

}
