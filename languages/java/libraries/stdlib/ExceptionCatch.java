import java.lang.classfile.instruction.ExceptionCatch;

/**
 * A pseudo-instruction modeling an entry in the `exception_table` array of a `Code` attribute.
 */
public interface ExceptionCatch extends PseudoInstruction {

  /**
   * Returns the handler for the exception.
   */
  public Label handler();

  /**
   * Returns the beginning of the instruction range for the guarded instructions.
   */
  public Label tryStart();

  /**
   * Returns the end of the instruction range for the guarded instructions.
   */
  public Label tryEnd();

  /**
   * {@return the type of the exception to catch, or empty if this handler catches everything}
   */
  public Optional<ClassEntry> catchType();

  /**
   * Returns an exception table pseudo-instruction.
   * @param handler the handler for the exception
   * @param tryStart the beginning of the instruction range for the guarded instructions
   * @param tryEnd the end of the instruction range for the guarded instructions
   * @param catchTypeEntry the type of exception to catch, or empty if this handler is unconditional
   */
  public static ExceptionCatch of(Label handler, Label tryStart, Label tryEnd, Optional<ClassEntry> catchTypeEntry);

  /**
   * Returns an exception table pseudo-instruction to catch everything.
   * @param handler the handler for the exception
   * @param tryStart the beginning of the instruction range for the guarded instructions
   * @param tryEnd the end of the instruction range for the guarded instructions
   */
  public static ExceptionCatch of(Label handler, Label tryStart, Label tryEnd);
}
