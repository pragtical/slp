import java.lang.classfile.instruction.MonitorInstruction;

/**
 * Models a `monitorenter` or `monitorexit` instruction in the `code` array of a `Code` attribute.
 */
public interface MonitorInstruction extends Instruction {

  /**
   * Returns a monitor instruction.
   * @param op the opcode for the specific type of monitor instruction, which must be of kind `Opcode.Kind#MONITOR`
   * @throws IllegalArgumentException if the opcode kind is not `Opcode.Kind#MONITOR`.
   */
  public static MonitorInstruction of(Opcode op);
}
