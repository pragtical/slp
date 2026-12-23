import java.lang.classfile.instruction.LineNumber;

/**
 * A pseudo-instruction which indicates the code for a given line number starts after the current position in a `Code` attribute.
 */
public interface LineNumber extends PseudoInstruction {

  /**
   * Returns the line number.
   */
  public int line();

  /**
   * Returns a line number pseudo-instruction.
   * @param line the line number
   * @throws IllegalArgumentException if `line` is not `u2`
   */
  public static LineNumber of(int line);
}
