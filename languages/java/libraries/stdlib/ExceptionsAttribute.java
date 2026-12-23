import java.lang.classfile.attribute.ExceptionsAttribute;

/**
 * Models the `Exceptions` attribute (JVMS 4.7.5), which records the exceptions declared to be thrown by this method.
 */
public interface ExceptionsAttribute extends Attribute, MethodElement {

  /**
   * Returns the exceptions declared to be thrown by this method.
   */
  public List<ClassEntry> exceptions();

  /**
   * Returns an `Exceptions` attribute.
   * @param exceptions the exceptions that may be thrown from this method
   * @throws IllegalArgumentException if the number of exceptions exceeds the limit of `u2`
   */
  public static ExceptionsAttribute of(List<ClassEntry> exceptions);

  /**
   * Returns an `Exceptions` attribute.
   * @param exceptions the exceptions that may be thrown from this method
   * @throws IllegalArgumentException if the number of exceptions exceeds the limit of `u2`
   */
  public static ExceptionsAttribute of(ClassEntry... exceptions);

  /**
   * Returns an `Exceptions` attribute.
   * @param exceptions the exceptions that may be thrown from this method
   * @throws IllegalArgumentException if the number of exceptions exceeds the limit of `u2`
   */
  public static ExceptionsAttribute ofSymbols(List<ClassDesc> exceptions);

  /**
   * Returns an `Exceptions` attribute.
   * @param exceptions the exceptions that may be thrown from this method
   * @throws IllegalArgumentException if the number of exceptions exceeds the limit of `u2`
   */
  public static ExceptionsAttribute ofSymbols(ClassDesc... exceptions);
}
