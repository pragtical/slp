import java.lang.classfile.instruction.ArrayLoadInstruction;

/**
 * Models an array load instruction in the `code` array of a `Code` attribute.
 */
public interface ArrayLoadInstruction extends Instruction {

  /**
   * Returns the component type of the array.
   */
  public TypeKind typeKind();

  /**
   * Returns an array load instruction.
   * @param op the opcode for the specific type of array load instruction, which must be of kind `Opcode.Kind#ARRAY_LOAD`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#ARRAY_LOAD`
   */
  public static ArrayLoadInstruction of(Opcode op);
}
