import java.lang.classfile.Instruction;

/**
 * Models an executable instruction in the `code` array of the `Code` attribute of a method.
 */
public interface Instruction extends CodeElement {

  /**
   * Returns the operation of this instruction.
   */
  public Opcode opcode();

  /**
   * Returns the size in bytes of this instruction.
   */
  public int sizeInBytes();
}
