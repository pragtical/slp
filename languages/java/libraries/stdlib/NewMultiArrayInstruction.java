import java.lang.classfile.instruction.NewMultiArrayInstruction;

/**
 * Models a `multianewarray` instruction in the `code` array of a `Code` attribute.
 */
public interface NewMultiArrayInstruction extends Instruction {

  /**
   * Returns the type of the array.
   */
  public ClassEntry arrayType();

  /**
   * Returns the number of dimensions of the array.
   */
  public int dimensions();

  /**
   * Returns a new multi-dimensional array instruction.
   * @param arrayTypeEntry the type of the array
   * @param dimensions the number of dimensions of the array
   * @throws IllegalArgumentException if `dimensions` is out of range
   */
  public static NewMultiArrayInstruction of(ClassEntry arrayTypeEntry, int dimensions);
}
