import java.lang.classfile.attribute.LineNumberTableAttribute;

/**
 * Models the `LineNumberTable` attribute (JVMS 4.7.12), which records the mapping between indexes into the `code` array and line numbers in the source file.
 */
public interface LineNumberTableAttribute extends Attribute {

  /**
   * Returns the table mapping bytecode offsets to source line numbers.
   */
  public List<LineNumberInfo> lineNumbers();

  /**
   * Returns a `LineNumberTable` attribute.
   * @param lines the line number descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static LineNumberTableAttribute of(List<LineNumberInfo> lines);
}
