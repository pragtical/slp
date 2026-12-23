import java.lang.classfile.attribute.InnerClassesAttribute;

/**
 * Models the `InnerClasses` attribute (JVMS 4.7.6), which records which classes referenced by this `class` file are nested classes.
 */
public interface InnerClassesAttribute extends Attribute, ClassElement {

  /**
   * Returns the nested classes used by this `class` file.
   */
  public List<InnerClassInfo> classes();

  /**
   * Returns an `InnerClasses` attribute.
   * @param innerClasses descriptions of the nested classes
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static InnerClassesAttribute of(List<InnerClassInfo> innerClasses);

  /**
   * Returns an `InnerClasses` attribute.
   * @param innerClasses descriptions of the nested classes
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static InnerClassesAttribute of(InnerClassInfo... innerClasses);
}
