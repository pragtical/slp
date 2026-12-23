import java.lang.foreign.SegmentAllocator;

/**
 * An object that may be used to allocate `memory segments`.
 */
public interface SegmentAllocator {

  /**
   * Converts a Java string into a null-terminated C string using the `UTF-8` charset, storing the result into a memory segment.
   * @param str the Java string to be converted into a C string
   * @return a new native segment containing the converted C string
   */
  public MemorySegment allocateFrom(String str);

  /**
   * Converts a Java string into a null-terminated C string using the provided charset, and storing the result into a memory segment.
   * @param str the Java string to be converted into a C string
   * @param charset the charset used to `encode` the string bytes
   * @return a new native segment containing the converted C string
   * @throws IllegalArgumentException if `charset` is not a `standard charset`
   */
  public MemorySegment allocateFrom(String str, Charset charset);

  /**
   * Encodes a Java string using the provided charset and stores the resulting byte array into a memory segment.
   * @param str the Java string to be encoded
   * @param charset the charset used to `encode` the string bytes
   * @param srcIndex the starting index of the source string
   * @param numChars the number of characters to be copied
   * @return a new native segment containing the encoded string
   * @throws IndexOutOfBoundsException if either `srcIndex` or `numChars` are `< 0`
   * @throws IndexOutOfBoundsException if `srcIndex > str.length() - numChars`
   */
  public MemorySegment allocateFrom(String str, Charset charset, int srcIndex, int numChars);

  /**
   * Returns a new memory segment initialized with the provided byte value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfByte layout, byte value);

  /**
   * Returns a new memory segment initialized with the provided char value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfChar layout, char value);

  /**
   * Returns a new memory segment initialized with the provided short value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfShort layout, short value);

  /**
   * Returns a new memory segment initialized with the provided int value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfInt layout, int value);

  /**
   * Returns a new memory segment initialized with the provided float value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfFloat layout, float value);

  /**
   * Returns a new memory segment initialized with the provided long value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfLong layout, long value);

  /**
   * Returns a new memory segment initialized with the provided double value.
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   */
  public MemorySegment allocateFrom(ValueLayout.OfDouble layout, double value);

  /**
   * {@return a new memory segment initialized with the `address` of the provided memory segment}
   * @param layout the layout of the block of memory to be allocated
   * @param value the value to be set in the newly allocated memory segment
   * @throws IllegalArgumentException if `value` is not a `native` segment
   */
  public MemorySegment allocateFrom(AddressLayout layout, MemorySegment value);

  /**
   * Returns a new memory segment initialized with the contents of the provided segment.
   * @param elementLayout the element layout of the allocated array
   * @param source the source segment
   * @param sourceElementLayout the element layout of the source segment
   * @param sourceOffset the starting offset, in bytes, of the source segment
   * @param elementCount the number of elements in the source segment to be copied
   * @throws IllegalArgumentException if `elementLayout.byteSize() != sourceElementLayout.byteSize()`
   * @throws IllegalArgumentException if the source segment/offset are incompatible with the alignment constraint in the source element layout
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   * @throws IllegalArgumentException if `sourceElementLayout.byteAlignment() > sourceElementLayout.byteSize()`
   * @throws IllegalStateException if the `scope` associated with `source` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `source.isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `elementCount * sourceElementLayout.byteSize()` overflows
   * @throws IllegalArgumentException if `elementCount < 0`
   * @throws IndexOutOfBoundsException if `sourceOffset > source.byteSize() - (elementCount * sourceElementLayout.byteSize())`
   * @throws IndexOutOfBoundsException if `sourceOffset < 0`
   */
  public MemorySegment allocateFrom(ValueLayout elementLayout, MemorySegment source, ValueLayout sourceElementLayout, long sourceOffset, long elementCount);

  /**
   * {@return a new memory segment initialized with the elements in the provided byte array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the byte elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfByte elementLayout, byte... elements);

  /**
   * {@return a new memory segment initialized with the elements in the provided short array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the short elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfShort elementLayout, short... elements);

  /**
   * {@return a new memory segment initialized with the elements in the provided char array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the char elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfChar elementLayout, char... elements);

  /**
   * {@return a new memory segment initialized with the elements in the provided int array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the int elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfInt elementLayout, int... elements);

  /**
   * {@return a new memory segment initialized with the elements in the provided float array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the float elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfFloat elementLayout, float... elements);

  /**
   * {@return a new memory segment initialized with the elements in the provided long array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the long elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfLong elementLayout, long... elements);

  /**
   * {@return a new memory segment initialized with the elements in the provided double array}
   * @param elementLayout the element layout of the array to be allocated
   * @param elements the double elements to be copied to the newly allocated memory block
   * @throws IllegalArgumentException if `elementLayout.byteAlignment() > elementLayout.byteSize()`
   */
  public MemorySegment allocateFrom(ValueLayout.OfDouble elementLayout, double... elements);

  /**
   * Returns a new memory segment with the given layout.
   * @param layout the layout of the block of memory to be allocated
   */
  public MemorySegment allocate(MemoryLayout layout);

  /**
   * Returns a new memory segment with the given `elementLayout` and `count`.
   * @param elementLayout the array element layout
   * @param count the array element count
   * @throws IllegalArgumentException if `elementLayout.byteSize() * count` overflows
   * @throws IllegalArgumentException if `count < 0`
   */
  public MemorySegment allocate(MemoryLayout elementLayout, long count);

  /**
   * Returns a new memory segment with the given `byteSize`.
   * @param byteSize the size (in bytes) of the block of memory to be allocated
   * @throws IllegalArgumentException if `byteSize < 0`
   */
  public MemorySegment allocate(long byteSize);

  /**
   * {@return a new memory segment with the given `byteSize` and `byteAlignment`}
   * @param byteSize the size (in bytes) of the block of memory to be allocated
   * @param byteAlignment the alignment (in bytes) of the block of memory to be allocated
   * @throws IllegalArgumentException if `byteSize < 0`, `byteAlignment <= 0`, or if `byteAlignment` is not a power of 2
   */
  public MemorySegment allocate(long byteSize, long byteAlignment);

  /**
   * Returns a segment allocator that responds to allocation requests by returning consecutive slices obtained from the provided segment.
   * @param segment the segment from which the returned allocator should slice from
   * @return a new slicing allocator
   * @throws IllegalArgumentException if the `segment` is `read-only`
   */
  public static SegmentAllocator slicingAllocator(MemorySegment segment);

  /**
   * Returns a segment allocator that responds to allocation requests by recycling a single segment.
   * @param segment the memory segment to be recycled by the returned allocator
   * @return an allocator that recycles an existing segment upon each new allocation request
   * @throws IllegalArgumentException if the `segment` is `read-only`
   */
  public static SegmentAllocator prefixAllocator(MemorySegment segment);
}
