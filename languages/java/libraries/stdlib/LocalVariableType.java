import java.lang.classfile.instruction.LocalVariableType;

/**
 * A pseudo-instruction which models a single entry in the `LocalVariableTypeTable` attribute.
 */
public interface LocalVariableType extends PseudoInstruction {

  /**
   * Returns the local variable slot.
   */
  public int slot();

  /**
   * Returns the local variable name.
   */
  public Utf8Entry name();

  /**
   * Returns the local variable generic signature string.
   */
  public Utf8Entry signature();

  /**
   * Returns the local variable generic signature.
   */
  public Signature signatureSymbol();

  /**
   * Returns the start range of the local variable scope.
   */
  public Label startScope();

  /**
   * Returns the end range of the local variable scope.
   */
  public Label endScope();

  /**
   * Returns a local variable type pseudo-instruction.
   * @param slot the local variable slot
   * @param nameEntry the local variable name
   * @param signatureEntry the local variable signature
   * @param startScope the start range of the local variable scope
   * @param endScope the end range of the local variable scope
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public static LocalVariableType of(int slot, Utf8Entry nameEntry, Utf8Entry signatureEntry, Label startScope, Label endScope);

  /**
   * Returns a local variable type pseudo-instruction.
   * @param slot the local variable slot
   * @param name the local variable name
   * @param signature the local variable signature
   * @param startScope the start range of the local variable scope
   * @param endScope the end range of the local variable scope
   * @throws IllegalArgumentException if `slot` is not `u2`
   */
  public static LocalVariableType of(int slot, String name, Signature signature, Label startScope, Label endScope);
}
