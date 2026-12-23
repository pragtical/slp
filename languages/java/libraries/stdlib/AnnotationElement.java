import java.lang.classfile.AnnotationElement;

/**
 * Models an element-value pair in the `element_value_pairs` table in the `annotation` structure defined in JVMS 4.7.16 or the `type_annotation` structure defined in JVMS 4.7.20.
 */
public interface AnnotationElement {

  /**
   * Returns the element name.
   */
  public Utf8Entry name();

  /**
   * Returns the element value.
   */
  public AnnotationValue value();

  /**
   * Returns an element-value pair.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement of(Utf8Entry name, AnnotationValue value);

  /**
   * Returns an element-value pair.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement of(String name, AnnotationValue value);

  /**
   * Returns an element-value pair for a class-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofClass(String name, ClassDesc value);

  /**
   * Returns an element-value pair for a string-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofString(String name, String value);

  /**
   * Returns an element-value pair for a long-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofLong(String name, long value);

  /**
   * Returns an element-value pair for an int-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofInt(String name, int value);

  /**
   * Returns an element-value pair for a char-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofChar(String name, char value);

  /**
   * Returns an element-value pair for a short-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofShort(String name, short value);

  /**
   * Returns an element-value pair for a byte-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofByte(String name, byte value);

  /**
   * Returns an element-value pair for a boolean-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofBoolean(String name, boolean value);

  /**
   * Returns an element-value pair for a double-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofDouble(String name, double value);

  /**
   * Returns an element-value pair for a float-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofFloat(String name, float value);

  /**
   * Returns an element-value pair for an annotation-valued element.
   * @param name the name of the key
   * @param value the associated value
   */
  public static AnnotationElement ofAnnotation(String name, Annotation value);

  /**
   * Returns an element-value pair for an array-valued element.
   * @param name the name of the key
   * @param values the associated values
   * @throws IllegalArgumentException if the number of associated values exceeds the limit of `u2`
   */
  public static AnnotationElement ofArray(String name, AnnotationValue... values);
}
