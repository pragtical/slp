import java.lang.classfile.instruction.ConstantInstruction;

/**
 * Models a constant-load instruction in the `code` array of a `Code` attribute, including `"intrinsic"`, `"argument"`, and `"load"` constant instructions.
 */
public interface ConstantInstruction extends Instruction {

  /**
   * Returns the constant value.
   */
  public ConstantDesc constantValue();

  /**
   * Returns the `computational type` of the constant.
   */
  public TypeKind typeKind();

  /**
   * Returns an intrinsic constant instruction.
   * @param op the opcode for the specific type of intrinsic constant instruction, which must be of kind `Opcode.Kind#CONSTANT`
   * @throws IllegalArgumentException if the opcode does not represent a constant with implicit value
   */
  public static IntrinsicConstantInstruction ofIntrinsic(Opcode op);

  /**
   * Returns an argument constant instruction.
   * @param op the opcode for the specific type of argument constant instruction, which must be `Opcode#BIPUSH` or `Opcode#SIPUSH`
   * @param value the constant value
   * @throws IllegalArgumentException if the opcode is not `Opcode#BIPUSH` or `Opcode#SIPUSH`, or if the constant value is out of range for the opcode
   */
  public static ArgumentConstantInstruction ofArgument(Opcode op, int value);

  /**
   * Returns a load constant instruction.
   * @param op the opcode for the specific type of load constant instruction, which must be of kind `Opcode.Kind#CONSTANT`
   * @param constant the constant value
   * @throws IllegalArgumentException if the opcode is not `Opcode#LDC`, `Opcode#LDC_W`, or `Opcode#LDC2_W`
   */
  public static LoadConstantInstruction ofLoad(Opcode op, LoadableConstantEntry constant);
}
