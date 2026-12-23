import java.lang.classfile.attribute.LineNumberInfo;

/**
 * Models a single line number entry in the `LineNumberTableAttribute`.
 */
public interface LineNumberInfo {

  /**
   * {@return the index into the code array at which the code for this line begins}
   */
  public int startPc();

  /**
   * Returns the line number within the original source file.
   */
  public int lineNumber();

  /**
   * Returns a line number description.
   * @param startPc the starting index of the code array for this line
   * @param lineNumber the line number within the original source file
   * @throws IllegalArgumentException if `startPc` or `lineNumber` is not `u2`
   */
  public static LineNumberInfo of(int startPc, int lineNumber);
}
