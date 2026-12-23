import java.lang.classfile.constantpool.Utf8Entry;

/**
 * Models a `CONSTANT_UTF8_info` constant, representing strings, in the constant pool of a `class` file.
 */
public interface Utf8Entry extends CharSequence, AnnotationConstantValueEntry {

  /**
   * Returns the string value for this entry.
   */
  public String stringValue();

  /**
   * Returns whether this entry describes the same string as the provided string.
   * @param s the string to compare to
   */
  public boolean equalsString(String s);

  /**
   * {@return whether this entry describes the descriptor string of this field type}
   * @param desc the field type
   */
  public boolean isFieldType(ClassDesc desc);

  /**
   * {@return whether this entry describes the descriptor string of this method type}
   * @param desc the method type
   */
  public boolean isMethodType(MethodTypeDesc desc);
}
