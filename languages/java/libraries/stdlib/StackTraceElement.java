/**
 * An element in a stack trace, as returned by `Throwable#getStackTrace()`.
 */
public class StackTraceElement extends Serializable {

  /**
   * Creates a stack trace element representing the specified execution point.
   * @param declaringClass the `binary name` of the class containing the execution point represented by the stack trace element
   * @param methodName the name of the method containing the execution point represented by the stack trace element
   * @param fileName the name of the file containing the execution point represented by the stack trace element, or `null` if this information is unavailable
   * @throws NullPointerException if `declaringClass` or `methodName` is null
   */
  public StackTraceElement(String declaringClass, String methodName, String fileName, int lineNumber);

  /**
   * Creates a stack trace element representing the specified execution point.
   * @param classLoaderName the class loader name if the class loader of the class containing the execution point represented by the stack trace is named; otherwise `null`
   * @param moduleName the module name if the class containing the execution point represented by the stack trace is in a named module; otherwise `null`
   * @param moduleVersion the module version if the class containing the execution point represented by the stack trace is in a named module that has a version; otherwise `null`
   * @param declaringClass the `binary name` of the class containing the execution point represented by the stack trace element
   * @param methodName the name of the method containing the execution point represented by the stack trace element
   * @param fileName the name of the file containing the execution point represented by the stack trace element, or `null` if this information is unavailable
   * @throws NullPointerException if `declaringClass` is `null` or `methodName` is `null`
   */
  public StackTraceElement(String classLoaderName, String moduleName, String moduleVersion, String declaringClass, String methodName, String fileName, int lineNumber);

  /**
   * Returns the name of the source file containing the execution point represented by this stack trace element.
   * @return the name of the file containing the execution point represented by this stack trace element, or `null` if this information is unavailable.
   */
  public String getFileName();

  /**
   * Returns the line number of the source line containing the execution point represented by this stack trace element.
   * @return the line number of the source line containing the execution point represented by this stack trace element, or a negative number if this information is unavailable.
   */
  public int getLineNumber();

  /**
   * Returns the module name of the module containing the execution point represented by this stack trace element.
   * @return the module name of the `Module` containing the execution point represented by this stack trace element; `null` if the module name is not available.
   */
  public String getModuleName();

  /**
   * Returns the module version of the module containing the execution point represented by this stack trace element.
   * @return the module version of the `Module` containing the execution point represented by this stack trace element; `null` if the module version is not available.
   */
  public String getModuleVersion();

  /**
   * Returns the name of the class loader of the class containing the execution point represented by this stack trace element.
   * @return the name of the class loader of the class containing the execution point represented by this stack trace element; `null` if the class loader is not named.
   */
  public String getClassLoaderName();

  /**
   * {@return the `binary name` of the `Class` containing the execution point represented by this stack trace element}
   */
  public String getClassName();

  /**
   * Returns the name of the method containing the execution point represented by this stack trace element.
   * @return the name of the method containing the execution point represented by this stack trace element.
   */
  public String getMethodName();

  /**
   * Returns true if the method containing the execution point represented by this stack trace element is a native method.
   * @return `true` if the method containing the execution point represented by this stack trace element is a native method.
   */
  public boolean isNativeMethod();

  /**
   * Returns a string representation of this stack trace element.
   */
  public String toString();

  /**
   * Returns true if the specified object is another `StackTraceElement` instance representing the same execution point as this instance.
   * @param obj the object to be compared with this stack trace element.
   * @return true if the specified object is another `StackTraceElement` instance representing the same execution point as this instance.
   */
  public boolean equals(Object obj);

  /**
   * Returns a hash code value for this stack trace element.
   */
  public int hashCode();
}
