import java.lang.classfile.attribute.PermittedSubclassesAttribute;

/**
 * Models the `PermittedSubclasses` attribute (JVMS 4.7.31), which indicates this class or interface is `sealed`, and which classes or interfaces may extend or implement this class or interface.
 */
public interface PermittedSubclassesAttribute extends Attribute, ClassElement {

  /**
   * Returns the list of permitted subclasses or subinterfaces.
   */
  public List<ClassEntry> permittedSubclasses();

  /**
   * Returns a `PermittedSubclasses` attribute.
   * @param permittedSubclasses the permitted subclasses or subinterfaces
   * @throws IllegalArgumentException if the number of permitted subclasses or subinterfaces exceeds the limit of `u2`
   */
  public static PermittedSubclassesAttribute of(List<ClassEntry> permittedSubclasses);

  /**
   * Returns a `PermittedSubclasses` attribute.
   * @param permittedSubclasses the permitted subclasses or subinterfaces
   * @throws IllegalArgumentException if the number of permitted subclasses or subinterfaces exceeds the limit of `u2`
   */
  public static PermittedSubclassesAttribute of(ClassEntry... permittedSubclasses);

  /**
   * Returns a `PermittedSubclasses` attribute.
   * @param permittedSubclasses the permitted subclasses or subinterfaces
   * @throws IllegalArgumentException if any of `permittedSubclasses` is primitive, or if the number of permitted subclasses or subinterfaces exceeds the limit of `u2`
   */
  public static PermittedSubclassesAttribute ofSymbols(List<ClassDesc> permittedSubclasses);

  /**
   * Returns a `PermittedSubclasses` attribute.
   * @param permittedSubclasses the permitted subclasses or subinterfaces
   * @throws IllegalArgumentException if any of `permittedSubclasses` is primitive, or if the number of permitted subclasses or subinterfaces exceeds the limit of `u2`
   */
  public static PermittedSubclassesAttribute ofSymbols(ClassDesc... permittedSubclasses);
}
