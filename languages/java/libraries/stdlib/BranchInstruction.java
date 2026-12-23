import java.lang.classfile.instruction.BranchInstruction;

/**
 * Models a branching instruction (conditional or unconditional) in the `code` array of a `Code` attribute.
 */
public interface BranchInstruction extends Instruction {

  /**
   * Returns the branch target of this instruction.
   */
  public Label target();

  /**
   * Returns a branch instruction.
   * @param op the opcode for the specific type of branch instruction, which must be of kind `Opcode.Kind#BRANCH`
   * @param target the target of the branch
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#BRANCH`
   */
  public static BranchInstruction of(Opcode op, Label target);
}
