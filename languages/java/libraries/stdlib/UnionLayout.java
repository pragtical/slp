import java.lang.foreign.UnionLayout;

/**
 * A group layout whose member layouts are laid out at the same starting offset.
 */
public interface UnionLayout extends GroupLayout {

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public UnionLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public UnionLayout withoutName();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public UnionLayout withByteAlignment(long byteAlignment);
}
