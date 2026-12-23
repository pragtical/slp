import java.lang.classfile.attribute.CodeAttribute;

/**
 * Models the `Code` attribute (JVMS 4.7.3), which contains the bytecode of this method.
 */
public interface CodeAttribute extends Attribute, CodeModel {

  /**
   * Returns the maximum size of the local variable table.
   */
  public int maxLocals();

  /**
   * Returns the maximum size of the operand stack.
   */
  public int maxStack();

  /**
   * Returns The length of the code array in bytes.
   */
  public int codeLength();

  /**
   * Returns the bytes (bytecode) of the code array.
   */
  public byte[] codeArray();

  /**
   * Returns the position of the `label` in the `codeArray`.
   * @param label a marker for a position within this `CodeAttribute`
   * @throws IllegalArgumentException if the `label` is not from this attribute
   */
  public int labelToBci(Label label);
}
