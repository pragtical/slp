import java.lang.classfile.instruction.StoreInstruction;

/**
 * Models a local variable store instruction in the `code` array of a `Code` attribute.
 */
public interface StoreInstruction extends Instruction {

  /**
   * Returns the local variable slot to store to.
   */
  public int slot();

  /**
   * {@return the `computational type` of the value to be stored}
   */
  public TypeKind typeKind();

  /**
   * Returns a local variable store instruction.
   * @param kind the type of the value to be stored
   * @param slot the local variable slot to store to
   * @throws IllegalArgumentException if `kind` is `void` or `slot` is not `u2`
   */
  public static StoreInstruction of(TypeKind kind, int slot);

  /**
   * Returns a local variable store instruction.
   * @param op the opcode for the specific type of store instruction, which must be of kind `Opcode.Kind#STORE`
   * @param slot the local variable slot to store to
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#STORE` or `slot` is out of range
   */
  public static StoreInstruction of(Opcode op, int slot);
}
