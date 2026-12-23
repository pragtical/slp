import java.lang.classfile.instruction.SwitchCase;

/**
 * Models a single case in a `lookupswitch` or `tableswitch` instruction.
 */
public interface SwitchCase {

  /**
   * Returns the integer value corresponding to this case.
   */
  public int caseValue();

  /**
   * Returns the branch target corresponding to this case.
   */
  public Label target();

  /**
   * Returns a new switch case.
   * @param caseValue the integer value for the case
   * @param target the branch target for the case
   */
  public static SwitchCase of(int caseValue, Label target);
}
