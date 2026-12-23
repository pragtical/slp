import java.lang.foreign.MemoryLayout;

/**
 * A memory layout describes the contents of a memory segment.
 */
public interface MemoryLayout {

  /**
   * Returns the layout size, in bytes.
   */
  public long byteSize();

  /**
   * Returns the name (if any) associated with this layout.
   */
  public Optional<String> name();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public MemoryLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public MemoryLayout withoutName();

  /**
   * Returns the alignment constraint associated with this layout, expressed in bytes.
   */
  public long byteAlignment();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public MemoryLayout withByteAlignment(long byteAlignment);

  /**
   * Returns `offset + (byteSize() * index)`.
   * @param offset the base offset
   * @param index the index to be scaled by the byte size of this layout
   * @throws IllegalArgumentException if `offset` or `index` is negative
   * @throws ArithmeticException if either the addition or multiplication overflows
   */
  public long scale(long offset, long index);

  /**
   * {@return a method handle that can be used to invoke `#scale(long, long)` on this layout}
   */
  public MethodHandle scaleHandle();

  /**
   * Computes the offset, in bytes, of the layout selected by the given layout path, where the initial layout in the path is this layout.
   * @param elements the layout path elements
   * @return The offset, in bytes, of the layout selected by the layout path in `elements`
   * @throws IllegalArgumentException if the layout path is not well-formed for this layout
   * @throws IllegalArgumentException if the layout path contains one or more open path elements
   * @throws IllegalArgumentException if the layout path contains one or more dereference path elements
   */
  public long byteOffset(PathElement... elements);

  /**
   * Creates a method handle that computes the offset, in bytes, of the layout selected by the given layout path, where the initial layout in the path is this layout.
   * @param elements the layout path elements
   * @return a method handle that computes the offset, in bytes, of the layout selected by the given layout path
   * @throws IllegalArgumentException if the layout path is not well-formed for this layout
   * @throws IllegalArgumentException if the layout path contains one or more dereference path elements
   */
  public MethodHandle byteOffsetHandle(PathElement... elements);

  /**
   * Creates a var handle that accesses a memory segment at the offset selected by the given layout path, where the initial layout in the path is this layout.
   * @param elements the layout path elements
   * @return a var handle that accesses a memory segment at the offset selected by the given layout path
   * @throws IllegalArgumentException if the layout path is not well-formed for this layout
   * @throws IllegalArgumentException if the layout selected by the provided path is not a `value layout`
   */
  public VarHandle varHandle(PathElement... elements);

  /**
   * Creates a var handle that accesses adjacent elements in a memory segment at offsets selected by the given layout path, where the accessed elements have this layout, and where the initial layout in the path is this layout.
   * @param elements the layout path elements
   * @return a var handle that accesses adjacent elements in a memory segment at offsets selected by the given layout path
   * @throws IllegalArgumentException if the layout path is not well-formed for this layout
   * @throws IllegalArgumentException if the layout selected by the provided path is not a `value layout`
   */
  public VarHandle arrayElementVarHandle(PathElement... elements);

  /**
   * Creates a method handle which, given a memory segment, returns a `slice` corresponding to the layout selected by the given layout path, where the initial layout in the path is this layout.
   * @param elements the layout path elements
   * @return a method handle that is used to slice a memory segment at the offset selected by the given layout path
   * @throws IllegalArgumentException if the layout path is not well-formed for this layout
   * @throws IllegalArgumentException if the layout path contains one or more dereference path elements
   */
  public MethodHandle sliceHandle(PathElement... elements);

  /**
   * Returns the layout selected from the provided path, where the initial layout in the path is this layout.
   * @param elements the layout path elements
   * @return the layout selected by the layout path in `elements`
   * @throws IllegalArgumentException if the layout path is not well-formed for this layout
   * @throws IllegalArgumentException if the layout path contains one or more dereference path elements
   * @throws IllegalArgumentException if the layout path contains one or more path elements that select one or more sequence element indices, such as `PathElement#sequenceElement(long)` and `PathElement#sequenceElement(long, long)`)
   */
  public MemoryLayout select(PathElement... elements);

  /**
   * Compares the specified object with this layout for equality.
   * @param other the object to be compared for equality with this layout
   * @return `true` if the specified object is equal to this layout
   */
  public boolean equals(Object other);

  /**
   * Returns the hash code value for this layout.
   */
  public int hashCode();

  /**
   * Returns the string representation of this layout.
   */
  public String toString();

  /**
   * Creates a padding layout with the given byte size.
   * @param byteSize the padding size (expressed in bytes)
   * @return the new selector layout
   * @throws IllegalArgumentException if `byteSize <= 0`
   */
  public static PaddingLayout paddingLayout(long byteSize);

  /**
   * Creates a sequence layout with the given element layout and element count.
   * @param elementCount the sequence element count
   * @param elementLayout the sequence element layout
   * @return the new sequence layout with the given element layout and size
   * @throws IllegalArgumentException if `elementCount` is negative
   * @throws IllegalArgumentException if `elementLayout.byteSize() * elementCount` overflows
   * @throws IllegalArgumentException if `elementLayout.byteSize() % elementLayout.byteAlignment() != 0`
   */
  public static SequenceLayout sequenceLayout(long elementCount, MemoryLayout elementLayout);

  /**
   * Creates a struct layout with the given member layouts.
   * @param elements The member layouts of the struct layout
   * @return a struct layout with the given member layouts
   * @throws IllegalArgumentException if the sum of the `byte sizes` of the member layouts overflows
   * @throws IllegalArgumentException if a member layout in `elements` occurs at an offset (relative to the start of the struct layout) which is not compatible with its alignment constraint
   */
  public static StructLayout structLayout(MemoryLayout... elements);

  /**
   * Creates a union layout with the given member layouts.
   * @param elements The member layouts of the union layout
   * @return a union layout with the given member layouts
   */
  public static UnionLayout unionLayout(MemoryLayout... elements);
}
