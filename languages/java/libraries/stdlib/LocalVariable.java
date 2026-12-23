import java.lang.classfile.instruction.LocalVariable;

/**
 * A pseudo-instruction which models a single entry in the `LocalVariableTable` attribute.
 */
public interface LocalVariable extends PseudoInstruction {

  /**
   * Returns the local variable slot.
   */
  public int slot();

  /**
   * Returns the local variable name.
   */
  public Utf8Entry name();

  /**
   * Returns the local variable field descriptor string.
   */
  public Utf8Entry type();

  /**
   * Returns the local variable type, as a symbolic descriptor.
   */
  public ClassDesc typeSymbol();

  /**
   * Returns the start range of the local variable scope.
   */
  public Label startScope();

  /**
   * Returns the end range of the local variable scope.
   */
  public Label endScope();

  /**
   * Returns a local variable pseudo-instruction.
   * @param slot the local variable slot
   * @param nameEntry the local variable name
   * @param descriptorEntry the local variable descriptor
   * @param startScope the start range of the local variable scope
   * @param endScope the end range of the local variable scope
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public static LocalVariable of(int slot, Utf8Entry nameEntry, Utf8Entry descriptorEntry, Label startScope, Label endScope);

  /**
   * Returns a local variable pseudo-instruction.
   * @param slot the local variable slot
   * @param name the local variable name
   * @param descriptor the local variable descriptor
   * @param startScope the start range of the local variable scope
   * @param endScope the end range of the local variable scope
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public static LocalVariable of(int slot, String name, ClassDesc descriptor, Label startScope, Label endScope);
}
