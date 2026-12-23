import java.lang.classfile.instruction.TypeCheckInstruction;

/**
 * Models an `instanceof` or a `checkcast` instruction in the `code` array of a `Code` attribute.
 */
public interface TypeCheckInstruction extends Instruction {

  /**
   * Returns the type against which the instruction checks.
   */
  public ClassEntry type();

  /**
   * Returns a type check instruction.
   * @param op the opcode for the specific type of type check instruction, which must be of kind `Opcode.Kind#TYPE_CHECK`
   * @param type the type against which to check or cast
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#TYPE_CHECK`
   */
  public static TypeCheckInstruction of(Opcode op, ClassEntry type);

  /**
   * Returns a type check instruction.
   * @param op the opcode for the specific type of type check instruction, which must be of kind `Opcode.Kind#TYPE_CHECK`
   * @param type the type against which to check or cast
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#TYPE_CHECK`, or if `type` is primitive
   */
  public static TypeCheckInstruction of(Opcode op, ClassDesc type);
}
