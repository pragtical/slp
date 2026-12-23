import java.lang.classfile.instruction.LoadInstruction;

/**
 * Models a local variable load instruction in the `code` array of a `Code` attribute.
 */
public interface LoadInstruction extends Instruction {

  /**
   * Returns the local variable slot to load from.
   */
  public int slot();

  /**
   * {@return the `computational type` of the value to be loaded}
   */
  public TypeKind typeKind();

  /**
   * Returns a local variable load instruction.
   * @param kind the type of the value to be loaded
   * @param slot the local variable slot to load from
   * @throws IllegalArgumentException if `kind` is `void` or `slot` is not `u2`
   */
  public static LoadInstruction of(TypeKind kind, int slot);

  /**
   * Returns a local variable load instruction.
   * @param op the opcode for the specific type of load instruction, which must be of kind `Opcode.Kind#LOAD`
   * @param slot the local variable slot to load from
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#LOAD` or `slot` is out of range
   */
  public static LoadInstruction of(Opcode op, int slot);
}
