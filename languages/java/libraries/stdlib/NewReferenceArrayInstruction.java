import java.lang.classfile.instruction.NewReferenceArrayInstruction;

/**
 * Models a `anewarray` instruction in the `code` array of a `Code` attribute.
 */
public interface NewReferenceArrayInstruction extends Instruction {

  /**
   * Returns the component type of the array.
   */
  public ClassEntry componentType();

  /**
   * Returns a new reference array instruction.
   * @param componentType the component type of the array
   */
  public static NewReferenceArrayInstruction of(ClassEntry componentType);
}
