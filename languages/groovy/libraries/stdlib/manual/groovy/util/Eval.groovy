import groovy.util.Eval;

/** Use `groovy.util.Eval` to access these members. */
class Eval {

  /** Evaluates the specified String expression and returns the result. For example: */
  static Object me(String expression);

  /** Evaluates the specified String expression and makes the parameter available inside the script, returning the result. For example, this code binds the 'x' variable: */
  static Object me(String symbol, Object object, String expression);

  /** Evaluates the specified String expression and makes the parameter available inside the script bound to a variable named 'x', returning the result. For example, this code executes without failure: */
  static Object x(Object x, String expression);

  /** Evaluates the specified String expression and makes the first two parameters available inside the script bound to variables named 'x' and 'y' respectively, returning the result. For example, this code executes without failure: */
  static Object xy(Object x, Object y, String expression);

  /** Evaluates the specified String expression and makes the first three parameters available inside the script bound to variables named 'x', 'y', and 'z' respectively, returning the result. For example, this code executes without failure: */
  static Object xyz(Object x, Object y, Object z, String expression);

}
