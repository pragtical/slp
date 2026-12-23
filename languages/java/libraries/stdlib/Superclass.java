import java.lang.classfile.Superclass;

/**
 * Models the superclass (JVMS 4.1) of a class.
 */
public interface Superclass extends ClassElement {

  /**
   * Returns the superclass.
   */
  public ClassEntry superclassEntry();

  /**
   * Returns a `Superclass` element.
   * @param superclassEntry the superclass
   */
  public static Superclass of(ClassEntry superclassEntry);
}
