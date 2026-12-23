import java.lang.classfile.attribute.NestHostAttribute;

/**
 * Models the `NestHost` attribute (JVMS 4.7.28), which indicates this class is a member of a nest and the host class of the nest.
 */
public interface NestHostAttribute extends Attribute, ClassElement {

  /**
   * Returns the host class of the nest to which this class belongs.
   */
  public ClassEntry nestHost();

  /**
   * Returns a `NestHost` attribute.
   * @param nestHost the host class of the nest
   */
  public static NestHostAttribute of(ClassEntry nestHost);

  /**
   * Returns a `NestHost` attribute.
   * @param nestHost the host class of the nest
   * @throws IllegalArgumentException if `nestHost` represents a primitive type
   */
  public static NestHostAttribute of(ClassDesc nestHost);
}
