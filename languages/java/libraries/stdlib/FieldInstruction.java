import java.lang.classfile.instruction.FieldInstruction;

/**
 * Models a field access instruction in the `code` array of a `Code` attribute.
 */
public interface FieldInstruction extends Instruction {

  /**
   * Returns the `FieldRefEntry` constant described by this instruction.
   */
  public FieldRefEntry field();

  /**
   * Returns the class holding the field.
   */
  public ClassEntry owner();

  /**
   * Returns the name of the field.
   */
  public Utf8Entry name();

  /**
   * Returns the field descriptor string of the field.
   */
  public Utf8Entry type();

  /**
   * Returns a symbolic descriptor for the type of the field.
   */
  public ClassDesc typeSymbol();

  /**
   * Returns a field access instruction.
   * @param op the opcode for the specific type of field access instruction, which must be of kind `Opcode.Kind#FIELD_ACCESS`
   * @param field a constant pool entry describing the field
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#FIELD_ACCESS`.
   */
  public static FieldInstruction of(Opcode op, FieldRefEntry field);

  /**
   * Returns a field access instruction.
   * @param op the opcode for the specific type of field access instruction, which must be of kind `Opcode.Kind#FIELD_ACCESS`
   * @param owner the class holding the field
   * @param name the name of the field
   * @param type the field descriptor
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#FIELD_ACCESS`.
   */
  public static FieldInstruction of(Opcode op, ClassEntry owner, Utf8Entry name, Utf8Entry type);

  /**
   * Returns a field access instruction.
   * @param op the opcode for the specific type of field access instruction, which must be of kind `Opcode.Kind#FIELD_ACCESS`
   * @param owner the class holding the field
   * @param nameAndType the name and field descriptor of the field
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#FIELD_ACCESS`.
   */
  public static FieldInstruction of(Opcode op, ClassEntry owner, NameAndTypeEntry nameAndType);
}
