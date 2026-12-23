import java.lang.classfile.instruction.LabelTarget;

/**
 * A pseudo-instruction which indicates that the specified label corresponds to the current position in the `Code` attribute.
 */
public interface LabelTarget extends PseudoInstruction {

  /**
   * Returns the label corresponding to this target.
   */
  public Label label();
}
