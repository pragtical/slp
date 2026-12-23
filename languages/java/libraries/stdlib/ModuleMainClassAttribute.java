import java.lang.classfile.attribute.ModuleMainClassAttribute;

/**
 * Models the `ModuleMainClass` attribute (JVMS 4.7.27), which appears on classes that `represent` module descriptors to indicate the main class of the module.
 */
public interface ModuleMainClassAttribute extends Attribute, ClassElement {

  /**
   * Returns main class for this module.
   */
  public ClassEntry mainClass();

  /**
   * Returns a `ModuleMainClass` attribute.
   * @param mainClass the main class
   */
  public static ModuleMainClassAttribute of(ClassEntry mainClass);

  /**
   * Returns a `ModuleMainClass` attribute.
   * @param mainClass the main class
   * @throws IllegalArgumentException if `mainClass` represents a primitive type
   */
  public static ModuleMainClassAttribute of(ClassDesc mainClass);
}
