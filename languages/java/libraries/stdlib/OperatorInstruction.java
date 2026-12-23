import java.lang.classfile.instruction.OperatorInstruction;

/**
 * Models an arithmetic operator instruction in the `code` array of a `Code` attribute.
 */
public interface OperatorInstruction extends Instruction {

  /**
   * Returns the operand type of the instruction.
   */
  public TypeKind typeKind();

  /**
   * Returns an operator instruction.
   * @param op the opcode for the specific type of operator instruction, which must be of kind `Opcode.Kind#OPERATOR`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#OPERATOR`.
   */
  public static OperatorInstruction of(Opcode op);
}
