import java.lang.classfile.instruction.StackInstruction;

/**
 * Models a stack manipulation instruction in the `code` array of a `Code` attribute.
 */
public interface StackInstruction extends Instruction {

  /**
   * Returns a stack manipulation instruction.
   * @param op the opcode for the specific type of stack instruction, which must be of kind `Opcode.Kind#STACK`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#STACK`.
   */
  public static StackInstruction of(Opcode op);
}
