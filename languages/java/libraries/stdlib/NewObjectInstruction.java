import java.lang.classfile.instruction.NewObjectInstruction;

/**
 * Models a `new` instruction in the `code` array of a `Code` attribute.
 */
public interface NewObjectInstruction extends Instruction {

  /**
   * Returns the type of object to create.
   */
  public ClassEntry className();

  /**
   * Returns a new object instruction.
   * @param className the type of object to create
   */
  public static NewObjectInstruction of(ClassEntry className);
}
