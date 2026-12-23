import java.lang.classfile.instruction.ThrowInstruction;

/**
 * Models an `athrow` instruction in the `code` array of a `Code` attribute.
 */
public interface ThrowInstruction extends Instruction {

  /**
   * Returns a throw instruction.
   */
  public static ThrowInstruction of();
}
