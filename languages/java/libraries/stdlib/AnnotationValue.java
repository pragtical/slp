import java.lang.classfile.AnnotationValue;

/**
 * Models an `element_value` structure, or a value of an element-value pair of an annotation, as defined in JVMS 4.7.16.1.
 */
public interface AnnotationValue {

  /**
   * The `tag` indicating the value of an element-value pair is `OfByte`.
   */
  public static final int TAG_BYTE;

  /**
   * The `tag` indicating the value of an element-value pair is `OfChar`.
   */
  public static final int TAG_CHAR;

  /**
   * The `tag` indicating the value of an element-value pair is `OfDouble`.
   */
  public static final int TAG_DOUBLE;

  /**
   * The `tag` indicating the value of an element-value pair is `OfFloat`.
   */
  public static final int TAG_FLOAT;

  /**
   * The `tag` indicating the value of an element-value pair is `OfInt`.
   */
  public static final int TAG_INT;

  /**
   * The `tag` indicating the value of an element-value pair is `OfLong`.
   */
  public static final int TAG_LONG;

  /**
   * The `tag` indicating the value of an element-value pair is `OfShort`.
   */
  public static final int TAG_SHORT;

  /**
   * The `tag` indicating the value of an element-value pair is `OfBoolean`.
   */
  public static final int TAG_BOOLEAN;

  /**
   * The `tag` indicating the value of an element-value pair is `OfString`.
   */
  public static final int TAG_STRING;

  /**
   * The `tag` indicating the value of an element-value pair is `OfEnum`.
   */
  public static final int TAG_ENUM;

  /**
   * The `tag` indicating the value of an element-value pair is `OfClass`.
   */
  public static final int TAG_CLASS;

  /**
   * The `tag` indicating the value of an element-value pair is `OfAnnotation`.
   */
  public static final int TAG_ANNOTATION;

  /**
   * The `tag` indicating the value of an element-value pair is `OfArray`.
   */
  public static final int TAG_ARRAY;

  /**
   * Returns the tag character for this value as per JVMS 4.7.16.1.
   */
  public int tag();

  /**
   * Returns an enum value for an element-value pair.
   * @param className the descriptor string of the enum class
   * @param constantName the name of the enum constant
   */
  public static OfEnum ofEnum(Utf8Entry className, Utf8Entry constantName);

  /**
   * Returns an enum value for an element-value pair.
   * @param className the descriptor of the enum class
   * @param constantName the name of the enum constant
   */
  public static OfEnum ofEnum(ClassDesc className, String constantName);

  /**
   * Returns a class value for an element-value pair.
   * @param className the descriptor string of the class
   */
  public static OfClass ofClass(Utf8Entry className);

  /**
   * Returns a class value for an element-value pair.
   * @param className the descriptor of the class
   */
  public static OfClass ofClass(ClassDesc className);

  /**
   * Returns a string value for an element-value pair.
   * @param value the string
   */
  public static OfString ofString(Utf8Entry value);

  /**
   * Returns a string value for an element-value pair.
   * @param value the string
   */
  public static OfString ofString(String value);

  /**
   * Returns a double value for an element-value pair.
   * @param value the double value
   */
  public static OfDouble ofDouble(DoubleEntry value);

  /**
   * Returns a double value for an element-value pair.
   * @param value the double value
   */
  public static OfDouble ofDouble(double value);

  /**
   * Returns a float value for an element-value pair.
   * @param value the float value
   */
  public static OfFloat ofFloat(FloatEntry value);

  /**
   * Returns a float value for an element-value pair.
   * @param value the float value
   */
  public static OfFloat ofFloat(float value);

  /**
   * Returns a long value for an element-value pair.
   * @param value the long value
   */
  public static OfLong ofLong(LongEntry value);

  /**
   * Returns a long value for an element-value pair.
   * @param value the long value
   */
  public static OfLong ofLong(long value);

  /**
   * Returns an int value for an element-value pair.
   * @param value the int value
   */
  public static OfInt ofInt(IntegerEntry value);

  /**
   * Returns an int value for an element-value pair.
   * @param value the int value
   */
  public static OfInt ofInt(int value);

  /**
   * Returns a short value for an element-value pair.
   * @param value the short value
   */
  public static OfShort ofShort(IntegerEntry value);

  /**
   * Returns a short value for an element-value pair.
   * @param value the short value
   */
  public static OfShort ofShort(short value);

  /**
   * Returns a char value for an element-value pair.
   * @param value the char value
   */
  public static OfChar ofChar(IntegerEntry value);

  /**
   * Returns a char value for an element-value pair.
   * @param value the char value
   */
  public static OfChar ofChar(char value);

  /**
   * Returns a byte value for an element-value pair.
   * @param value the byte value
   */
  public static OfByte ofByte(IntegerEntry value);

  /**
   * Returns a byte value for an element-value pair.
   * @param value the byte value
   */
  public static OfByte ofByte(byte value);

  /**
   * Returns a boolean value for an element-value pair.
   * @param value the boolean value
   */
  public static OfBoolean ofBoolean(IntegerEntry value);

  /**
   * Returns a boolean value for an element-value pair.
   * @param value the boolean value
   */
  public static OfBoolean ofBoolean(boolean value);

  /**
   * Returns an annotation value for an element-value pair.
   * @param value the annotation
   */
  public static OfAnnotation ofAnnotation(Annotation value);

  /**
   * Returns an array value for an element-value pair.
   * @param values the array elements
   * @throws IllegalArgumentException if the length of array exceeds the limit of `u2`
   */
  public static OfArray ofArray(List<AnnotationValue> values);

  /**
   * Returns an array value for an element-value pair.
   * @param values the array elements
   * @throws IllegalArgumentException if the length of array exceeds the limit of `u2`
   */
  public static OfArray ofArray(AnnotationValue... values);

  /**
   * Returns an annotation element.
   * @param value the annotation value
   * @throws IllegalArgumentException when the `value` parameter is not a primitive, a wrapper of primitive, a String, a ClassDesc, an enum constant, or an array of one of these; or any array has length over the limit of `u2`
   */
  public static AnnotationValue of(Object value);
}
