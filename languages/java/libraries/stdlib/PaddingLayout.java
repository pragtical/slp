import java.lang.foreign.PaddingLayout;

/**
 * A padding layout.
 */
public interface PaddingLayout extends MemoryLayout {

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public PaddingLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public PaddingLayout withoutName();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public PaddingLayout withByteAlignment(long byteAlignment);
}
