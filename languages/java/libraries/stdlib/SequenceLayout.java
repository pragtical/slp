import java.lang.foreign.SequenceLayout;

/**
 * A compound layout that denotes a homogeneous repetition of a given element layout.
 */
public interface SequenceLayout extends MemoryLayout {

  /**
   * Returns the element layout of this sequence layout.
   */
  public MemoryLayout elementLayout();

  /**
   * Returns the element count of this sequence layout.
   */
  public long elementCount();

  /**
   * {@return a sequence layout with the same characteristics of this layout, but with the given element count}
   * @param elementCount the new element count
   * @throws IllegalArgumentException if `elementCount` is negative
   * @throws IllegalArgumentException if `elementLayout.bitSize() * elementCount` overflows
   */
  public SequenceLayout withElementCount(long elementCount);

  /**
   * Rearranges the elements in this sequence layout into a multidimensional sequence layout.
   * @param elementCounts an array of element counts, of which at most one can be `-1`
   * @return a sequence layout where element layouts in the `flattened projection` of this sequence layout (see `#flatten()`) are re-arranged into one or more nested sequence layouts
   */
  public SequenceLayout reshape(long... elementCounts);

  /**
   * Returns a flattened sequence layout.
   * @return a sequence layout with the same size as this layout (but, possibly, with different element count), whose element layout is not a sequence layout
   */
  public SequenceLayout flatten();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public SequenceLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public MemoryLayout withoutName();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public SequenceLayout withByteAlignment(long byteAlignment);
}
