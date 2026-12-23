import java.lang.annotation.Annotation;

/**
 * The common interface extended by all annotation interfaces.
 */
public interface Annotation {

  /**
   * Returns true if the specified object represents an annotation that is logically equivalent to this one.
   * @return true if the specified object represents an annotation that is logically equivalent to this one, otherwise false
   */
  public boolean equals(Object obj);

  /**
   * Returns the hash code of this annotation.
   * @return the hash code of this annotation
   */
  public int hashCode();

  /**
   * Returns a string representation of this annotation.
   * @return a string representation of this annotation
   */
  public String toString();

  /**
   * Returns the annotation interface of this annotation.
   * @return the annotation interface of this annotation
   */
  public Class<? extends Annotation> annotationType();
}

/**
 * Models an `annotation` structure (JVMS 4.7.16) or part of a `type_annotation` structure (JVMS 4.7.20).
 */
public interface Annotation {

  /**
   * Returns the constant pool entry holding the `descriptor string` of the annotation interface.
   */
  public Utf8Entry className();

  /**
   * Returns the annotation interface, as a symbolic descriptor.
   */
  public ClassDesc classSymbol();

  /**
   * Returns the element-value pairs of the annotation.
   */
  public List<AnnotationElement> elements();

  /**
   * Returns an annotation.
   * @param annotationClass the constant pool entry holding the descriptor string of the annotation interface
   * @param elements the element-value pairs of the annotation
   * @throws IllegalArgumentException if the number of pairs exceeds the limit of `u2`
   */
  public static Annotation of(Utf8Entry annotationClass, List<AnnotationElement> elements);

  /**
   * Returns an annotation.
   * @param annotationClass the constant pool entry holding the descriptor string of the annotation interface
   * @param elements the element-value pairs of the annotation
   * @throws IllegalArgumentException if the number of pairs exceeds the limit of `u2`
   */
  public static Annotation of(Utf8Entry annotationClass, AnnotationElement... elements);

  /**
   * Returns an annotation.
   * @param annotationClass the descriptor of the annotation interface
   * @param elements the element-value pairs of the annotation
   * @throws IllegalArgumentException if the number of pairs exceeds the limit of `u2`
   */
  public static Annotation of(ClassDesc annotationClass, List<AnnotationElement> elements);

  /**
   * Returns an annotation.
   * @param annotationClass the descriptor of the annotation interface
   * @param elements the element-value pairs of the annotation
   * @throws IllegalArgumentException if the number of pairs exceeds the limit of `u2`
   */
  public static Annotation of(ClassDesc annotationClass, AnnotationElement... elements);
}

/**
 * An Annotation object is used as a wrapper for a text attribute value if the attribute has annotation characteristics.
 */
public class Annotation {

  /**
   * Constructs an annotation record with the given value, which may be null.
   * @param value the value of the attribute
   */
  public Annotation(Object value);

  /**
   * Returns the value of the attribute, which may be null.
   * @return the value of the attribute
   */
  public Object getValue();

  /**
   * Returns the String representation of this Annotation.
   * @return the `String` representation of this `Annotation`
   */
  public String toString();
}
