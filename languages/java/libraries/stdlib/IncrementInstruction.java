import java.lang.classfile.instruction.IncrementInstruction;

/**
 * Models a local variable increment instruction in the `code` array of a `Code` attribute.
 */
public interface IncrementInstruction extends Instruction {

  /**
   * Returns the local variable slot to increment.
   */
  public int slot();

  /**
   * Returns the value to increment by.
   */
  public int constant();

  /**
   * Returns an increment instruction.
   * @param slot the local variable slot to increment
   * @param constant the value to increment by
   * @throws IllegalArgumentException if `slot` or `constant` is out of range
   */
  public static IncrementInstruction of(int slot, int constant);

  /**
   * Returns an increment instruction.
   * @param op the opcode for the specific type of increment instruction, which must be of kind `Opcode.Kind#INCREMENT`
   * @param slot the local variable slot to increment
   * @param constant the increment constant
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#INCREMENT` or `slot` or `constant` is out of range
   */
  public static IncrementInstruction of(Opcode op, int slot, int constant);
}
