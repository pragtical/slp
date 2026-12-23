import groovy.lang.MissingMethodException;

/** Use `groovy.lang.MissingMethodException` to access these members. */
class MissingMethodException {

  /** Returns the supplied arguments. */
  Object[] getArguments();

  /** Returns a detailed message including argument and suggestion information. */
  String getMessage();

  /** Call `MissingMethodException.getMethod()`. */
  String getMethod();

  /** Call `MissingMethodException.getType()`. */
  Class<?> getType();

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/lang/MissingMethodException.html */
  boolean isStatic();

}
