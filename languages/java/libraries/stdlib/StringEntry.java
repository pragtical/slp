import java.lang.classfile.constantpool.StringEntry;

/**
 * Models a `CONSTANT_String_info` structure, or a string constant, in the constant pool of a `class` file.
 */
public interface StringEntry extends ConstantValueEntry {

  /**
   * Returns the UTF constant pool entry describing the string contents.
   */
  public Utf8Entry utf8();

  /**
   * Returns the string value for this entry.
   */
  public String stringValue();

  /**
   * Returns whether this entry describes the same string as the provided string.
   * @param value the string to compare to
   */
  public boolean equalsString(String value);
}
