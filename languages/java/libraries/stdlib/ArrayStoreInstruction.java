import java.lang.classfile.instruction.ArrayStoreInstruction;

/**
 * Models an array store instruction in the `code` array of a `Code` attribute.
 */
public interface ArrayStoreInstruction extends Instruction {

  /**
   * Returns the component type of the array.
   */
  public TypeKind typeKind();

  /**
   * Returns an array store instruction.
   * @param op the opcode for the specific type of array store instruction, which must be of kind `Opcode.Kind#ARRAY_STORE`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#ARRAY_STORE`
   */
  public static ArrayStoreInstruction of(Opcode op);
}
