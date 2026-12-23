import java.lang.classfile.instruction.LookupSwitchInstruction;

/**
 * Models a `lookupswitch` instruction in the `code` array of a `Code` attribute.
 */
public interface LookupSwitchInstruction extends Instruction {

  /**
   * Returns the target of the default case.
   */
  public Label defaultTarget();

  /**
   * Returns the cases of the switch.
   */
  public List<SwitchCase> cases();

  /**
   * Returns a lookup switch instruction.
   * @param defaultTarget the default target of the switch
   * @param cases the cases of the switch
   */
  public static LookupSwitchInstruction of(Label defaultTarget, List<SwitchCase> cases);
}
