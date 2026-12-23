import java.lang.classfile.attribute.AnnotationDefaultAttribute;

/**
 * Models the `AnnotationDefault` attribute (JVMS 4.7.22), which records the default value (JLS 9.6.2) for the annotation interface element defined by this method.
 */
public interface AnnotationDefaultAttribute extends Attribute, MethodElement {

  /**
   * {@return the default value of the annotation interface element defined by the enclosing method}
   */
  public AnnotationValue defaultValue();

  /**
   * Returns an `AnnotationDefault` attribute.
   * @param annotationDefault the default value of the annotation interface element
   */
  public static AnnotationDefaultAttribute of(AnnotationValue annotationDefault);
}
