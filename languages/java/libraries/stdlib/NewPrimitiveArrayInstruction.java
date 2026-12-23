import java.lang.classfile.instruction.NewPrimitiveArrayInstruction;

/**
 * Models a `newarray` instruction in the `code` array of a `Code` attribute.
 */
public interface NewPrimitiveArrayInstruction extends Instruction {

  /**
   * Returns the component type of the array.
   */
  public TypeKind typeKind();

  /**
   * Returns a new primitive array instruction.
   * @param typeKind the component type of the array
   * @throws IllegalArgumentException when `typeKind` is not primitive or is `void`
   */
  public static NewPrimitiveArrayInstruction of(TypeKind typeKind);
}
