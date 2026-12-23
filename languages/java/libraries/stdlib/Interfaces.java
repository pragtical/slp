import java.lang.classfile.Interfaces;

/**
 * Models the interfaces (JVMS 4.1) of a class.
 */
public interface Interfaces extends ClassElement {

  /**
   * Returns the interfaces of this class, may be empty.
   */
  public List<ClassEntry> interfaces();

  /**
   * Returns an `Interfaces` element.
   * @param interfaces the interfaces
   * @throws IllegalArgumentException if the number of interfaces exceeds the limit of `u2`
   */
  public static Interfaces of(List<ClassEntry> interfaces);

  /**
   * Returns an `Interfaces` element.
   * @param interfaces the interfaces
   * @throws IllegalArgumentException if the number of interfaces exceeds the limit of `u2`
   */
  public static Interfaces of(ClassEntry... interfaces);

  /**
   * Returns an `Interfaces` element.
   * @param interfaces the interfaces
   * @throws IllegalArgumentException if any of `interfaces` is primitive, or if the number of interfaces exceeds the limit of `u2`
   */
  public static Interfaces ofSymbols(List<ClassDesc> interfaces);

  /**
   * Returns an `Interfaces` element.
   * @param interfaces the interfaces
   * @throws IllegalArgumentException if any of `interfaces` is primitive, or if the number of interfaces exceeds the limit of `u2`
   */
  public static Interfaces ofSymbols(ClassDesc... interfaces);
}
