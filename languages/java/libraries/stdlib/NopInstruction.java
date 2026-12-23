import java.lang.classfile.instruction.NopInstruction;

/**
 * Models a `nop` instruction in the `code` array of a `Code` attribute.
 */
public interface NopInstruction extends Instruction {

  /**
   * Returns a no-op instruction.
   */
  public static NopInstruction of();
}
