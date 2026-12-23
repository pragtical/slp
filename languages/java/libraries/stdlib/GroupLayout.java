import java.lang.foreign.GroupLayout;

/**
 * A compound layout that is an aggregation of multiple, heterogeneous member layouts.
 */
public interface GroupLayout extends MemoryLayout {

  /**
   * Returns the member layouts of this group layout.
   */
  public List<MemoryLayout> memberLayouts();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public GroupLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public GroupLayout withoutName();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public GroupLayout withByteAlignment(long byteAlignment);
}
