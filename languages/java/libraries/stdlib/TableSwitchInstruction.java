import java.lang.classfile.instruction.TableSwitchInstruction;

/**
 * Models a `tableswitch` instruction in the `code` array of a `Code` attribute.
 */
public interface TableSwitchInstruction extends Instruction {

  /**
   * Returns the low value of the switch target range, inclusive.
   */
  public int lowValue();

  /**
   * Returns the high value of the switch target range, inclusive.
   */
  public int highValue();

  /**
   * Returns the default target of the switch.
   */
  public Label defaultTarget();

  /**
   * Returns the cases of the switch.
   */
  public List<SwitchCase> cases();

  /**
   * Returns a table switch instruction.
   * @param lowValue the low value of the switch target range, inclusive
   * @param highValue the high value of the switch target range, inclusive
   * @param defaultTarget the default target of the switch
   * @param cases the cases of the switch; duplicate or out of bound case handling is not specified
   * @throws IllegalArgumentException if the low value is greater than the high value, or if there are too many targets between the low and high values
   */
  public static TableSwitchInstruction of(int lowValue, int highValue, Label defaultTarget, List<SwitchCase> cases);
}
