import java.lang.classfile.instruction.ReturnInstruction;

/**
 * Models a return-from-method instruction in the `code` array of a `Code` attribute.
 */
public interface ReturnInstruction extends Instruction {

  /**
   * {@return the `computational type`, including `void`, of the return instruction}
   */
  public TypeKind typeKind();

  /**
   * Returns a return instruction.
   * @param typeKind the type of the return instruction
   */
  public static ReturnInstruction of(TypeKind typeKind);

  /**
   * Returns a return instruction.
   * @param op the opcode for the specific type of return instruction, which must be of kind `Opcode.Kind#RETURN`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#RETURN`.
   */
  public static ReturnInstruction of(Opcode op);
}
