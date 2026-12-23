import java.lang.classfile.instruction.ConvertInstruction;

/**
 * Models a primitive conversion instruction in the `code` array of a `Code` attribute, such as `i2l`.
 */
public interface ConvertInstruction extends Instruction {

  /**
   * Returns the source type to convert from.
   */
  public TypeKind fromType();

  /**
   * Returns the destination type to convert to.
   */
  public TypeKind toType();

  /**
   * Returns a conversion instruction.
   * @param fromType the type to convert from
   * @param toType the type to convert to
   * @throws IllegalArgumentException if this is not a valid conversion
   */
  public static ConvertInstruction of(TypeKind fromType, TypeKind toType);

  /**
   * Returns a conversion instruction.
   * @param op the opcode for the specific type of conversion instruction, which must be of kind `Opcode.Kind#CONVERT`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#CONVERT`.
   */
  public static ConvertInstruction of(Opcode op);
}
