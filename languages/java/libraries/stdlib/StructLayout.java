import java.lang.foreign.StructLayout;

/**
 * A group layout whose member layouts are laid out one after the other.
 */
public interface StructLayout extends GroupLayout {

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public StructLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public StructLayout withoutName();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public StructLayout withByteAlignment(long byteAlignment);
}
