import java.lang.foreign.MemorySegment;

/**
 * A memory segment provides access to a contiguous region of memory.
 */
public interface MemorySegment {

  /**
   * Returns the address of this memory segment.
   */
  public long address();

  /**
   * Returns the Java object stored in the on-heap region of memory backing this memory segment, if any.
   * @return the Java object associated with this memory segment, if any
   */
  public Optional<Object> heapBase();

  /**
   * Returns a spliterator for this memory segment.
   * @param elementLayout the layout to be used for splitting
   * @return the element spliterator for this segment
   * @throws IllegalArgumentException if `elementLayout.byteSize() == 0`
   * @throws IllegalArgumentException if `byteSize() % elementLayout.byteSize() != 0`
   * @throws IllegalArgumentException if `elementLayout.byteSize() % elementLayout.byteAlignment() != 0`
   * @throws IllegalArgumentException if this segment is incompatible with the alignment constraint in the provided layout.
   */
  public Spliterator<MemorySegment> spliterator(MemoryLayout elementLayout);

  /**
   * Returns a sequential `Stream` over disjoint slices (whose size matches that of the specified layout) in this segment.
   * @param elementLayout the layout to be used for splitting
   * @return a sequential `Stream` over disjoint slices in this segment
   * @throws IllegalArgumentException if `elementLayout.byteSize() == 0`
   * @throws IllegalArgumentException if `byteSize() % elementLayout.byteSize() != 0`
   * @throws IllegalArgumentException if `elementLayout.byteSize() % elementLayout.byteAlignment() != 0`
   * @throws IllegalArgumentException if this segment is incompatible with the alignment constraint in the provided layout
   */
  public Stream<MemorySegment> elements(MemoryLayout elementLayout);

  /**
   * Returns the scope associated with this memory segment.
   */
  public Scope scope();

  /**
   * Returns `true` if this segment can be accessed from the provided thread.
   * @param thread the thread to be tested
   */
  public boolean isAccessibleBy(Thread thread);

  /**
   * Returns the size (in bytes) of this memory segment.
   */
  public long byteSize();

  /**
   * {@return the maximum byte alignment associated with this memory segment}
   */
  public long maxByteAlignment();

  /**
   * Returns a slice of this memory segment, at the given offset.
   * @param offset The new segment base offset (relative to the address of this segment), specified in bytes
   * @param newSize The new segment size, specified in bytes
   * @return a slice of this memory segment
   * @throws IndexOutOfBoundsException if `offset < 0`, `offset > byteSize()`, `newSize < 0`, or `newSize > byteSize() - offset`
   */
  public MemorySegment asSlice(long offset, long newSize);

  /**
   * Returns a slice of this memory segment, at the given offset, with the provided alignment constraint.
   * @param offset The new segment base offset (relative to the address of this segment), specified in bytes
   * @param newSize The new segment size, specified in bytes
   * @param byteAlignment The alignment constraint (in bytes) of the returned slice
   * @return a slice of this memory segment
   * @throws IndexOutOfBoundsException if `offset < 0`, `offset > byteSize()`, `newSize < 0`, or `newSize > byteSize() - offset`
   * @throws IllegalArgumentException if this segment cannot be accessed at `offset` under the provided alignment constraint
   * @throws IllegalArgumentException if `byteAlignment <= 0`, or if `byteAlignment` is not a power of 2
   */
  public MemorySegment asSlice(long offset, long newSize, long byteAlignment);

  /**
   * Returns a slice of this memory segment with the given layout, at the given offset.
   * @param offset The new segment base offset (relative to the address of this segment), specified in bytes
   * @param layout The layout of the segment slice
   * @throws IndexOutOfBoundsException if `offset < 0`, `offset > byteSize()`, or `layout.byteSize() > byteSize() - offset`
   * @throws IllegalArgumentException if this segment cannot be accessed at `offset` under the alignment constraint specified by `layout`
   * @return a slice of this memory segment
   */
  public MemorySegment asSlice(long offset, MemoryLayout layout);

  /**
   * Returns a slice of this memory segment, at the given offset.
   * @param offset The new segment base offset (relative to the address of this segment), specified in bytes
   * @return a slice of this memory segment
   * @throws IndexOutOfBoundsException if `offset < 0`, or `offset > byteSize()`
   */
  public MemorySegment asSlice(long offset);

  /**
   * Returns a new memory segment that has the same address and scope as this segment, but with the provided size.
   * @param newSize the size of the returned segment
   * @return a new memory segment that has the same address and scope as this segment, but the new provided size
   * @throws IllegalArgumentException if `newSize < 0`
   * @throws UnsupportedOperationException if this segment is not a `native` segment
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public MemorySegment reinterpret(long newSize);

  /**
   * Returns a new memory segment with the same address and size as this segment, but with the provided arena's scope.
   * @param arena the arena to be associated with the returned segment
   * @param cleanup the cleanup action that should be executed when the provided arena is closed (can be `null`)
   * @return a new memory segment with unbounded size
   * @throws IllegalStateException if `arena.scope().isAlive() == false`
   * @throws UnsupportedOperationException if this segment is not a `native` segment
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public MemorySegment reinterpret(Arena arena, Consumer<MemorySegment> cleanup);

  /**
   * Returns a new segment with the same address as this segment, but with the provided size and the provided arena's scope.
   * @param newSize the size of the returned segment
   * @param arena the arena to be associated with the returned segment
   * @param cleanup the cleanup action that should be executed when the provided arena is closed (can be `null`).
   * @return a new segment that has the same address as this segment, but with the new size and its scope set to that of the provided arena.
   * @throws UnsupportedOperationException if this segment is not a `native` segment
   * @throws IllegalArgumentException if `newSize < 0`
   * @throws IllegalStateException if `arena.scope().isAlive() == false`
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled
   */
  public MemorySegment reinterpret(long newSize, Arena arena, Consumer<MemorySegment> cleanup);

  /**
   * Returns `true`, if this segment is read-only.
   */
  public boolean isReadOnly();

  /**
   * Returns a read-only view of this segment.
   */
  public MemorySegment asReadOnly();

  /**
   * Returns `true` if this segment is a native segment.
   */
  public boolean isNative();

  /**
   * Returns `true` if this segment is a mapped segment.
   */
  public boolean isMapped();

  /**
   * Returns a slice of this segment that is the overlap between this and the provided segment.
   * @param other the segment to test for an overlap with this segment
   * @return a slice of this segment (where overlapping occurs)
   */
  public Optional<MemorySegment> asOverlappingSlice(MemorySegment other);

  /**
   * Fills the contents of this memory segment with the given value.
   * @param value the value to write into this segment
   * @return this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public MemorySegment fill(byte value);

  /**
   * Performs a bulk copy from the given source segment to this segment.
   * @param src the source segment
   * @throws IndexOutOfBoundsException if `src.byteSize() > this.byteSize()`
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if the `scope` associated with `src` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `src.isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if this segment is `read-only`
   * @return this segment
   */
  public MemorySegment copyFrom(MemorySegment src);

  /**
   * Finds and returns the offset, in bytes, of the first mismatch between this segment and the given other segment.
   * @param other the segment to be tested for a mismatch with this segment
   * @return the relative offset, in bytes, of the first mismatch between this and the given other segment, otherwise -1 if no mismatch
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if the `scope` associated with `other` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `other.isAccessibleBy(T) == false`
   */
  public long mismatch(MemorySegment other);

  /**
   * Determines whether all the contents of this mapped segment are resident in physical memory.
   * @return `true` if it is likely that the contents of this segment are resident in physical memory
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws UnsupportedOperationException if this segment is not a mapped memory segment, e.g. if `isMapped() == false`
   */
  public boolean isLoaded();

  /**
   * Loads the contents of this mapped segment into physical memory.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws UnsupportedOperationException if this segment is not a mapped memory segment, e.g. if `isMapped() == false`
   */
  public void load();

  /**
   * Unloads the contents of this mapped segment from physical memory.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws UnsupportedOperationException if this segment is not a mapped memory segment, e.g. if `isMapped() == false`
   */
  public void unload();

  /**
   * Forces any changes made to the contents of this mapped segment to be written to the storage device described by the mapped segment's file descriptor.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws UnsupportedOperationException if this segment is not a mapped memory segment, e.g. if `isMapped() == false`
   * @throws UncheckedIOException if there is an I/O error writing the contents of this segment to the associated storage device
   */
  public void force();

  /**
   * Wraps this segment in a `ByteBuffer`.
   * @return a `ByteBuffer` view of this memory segment
   * @throws UnsupportedOperationException if this segment cannot be mapped onto a `ByteBuffer` instance, e.g. if it is a heap segment backed by an array other than `byte[]`), or if its size is greater than `Integer#MAX_VALUE`
   */
  public ByteBuffer asByteBuffer();

  /**
   * Copy the contents of this memory segment into a new byte array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @return a new byte array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `byte[]` instance, e.g. its size is greater than `Integer#MAX_VALUE`
   */
  public byte[] toArray(ValueLayout.OfByte elementLayout);

  /**
   * Copy the contents of this memory segment into a new short array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @return a new short array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `short[]` instance, e.g. because `byteSize() % 2 != 0`, or `byteSize() / 2 > Integer.MAX_VALUE`
   */
  public short[] toArray(ValueLayout.OfShort elementLayout);

  /**
   * Copy the contents of this memory segment into a new char array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @return a new char array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `char[]` instance, e.g. because `byteSize() % 2 != 0`, or `byteSize() / 2 > Integer.MAX_VALUE`
   */
  public char[] toArray(ValueLayout.OfChar elementLayout);

  /**
   * Copy the contents of this memory segment into a new int array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element.
   * @return a new int array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `int[]` instance, e.g. because `byteSize() % 4 != 0`, or `byteSize() / 4 > Integer.MAX_VALUE`
   */
  public int[] toArray(ValueLayout.OfInt elementLayout);

  /**
   * Copy the contents of this memory segment into a new float array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @return a new float array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `float[]` instance, e.g. because `byteSize() % 4 != 0`, or `byteSize() / 4 > Integer.MAX_VALUE`
   */
  public float[] toArray(ValueLayout.OfFloat elementLayout);

  /**
   * Copy the contents of this memory segment into a new long array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @return a new long array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `long[]` instance, e.g. because `byteSize() % 8 != 0`, or `byteSize() / 8 > Integer.MAX_VALUE`
   */
  public long[] toArray(ValueLayout.OfLong elementLayout);

  /**
   * Copy the contents of this memory segment into a new double array.
   * @param elementLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @return a new double array whose contents are copied from this memory segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalStateException if this segment's contents cannot be copied into a `double[]` instance, e.g. because `byteSize() % 8 != 0`, or `byteSize() / 8 > Integer.MAX_VALUE`
   */
  public double[] toArray(ValueLayout.OfDouble elementLayout);

  /**
   * Reads a null-terminated string from this segment at the given offset, using the `UTF-8` charset.
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a Java string constructed from the bytes read from the given starting address up to (but not including) the first `'\0'` terminator character (assuming one is found)
   * @throws IllegalArgumentException if the size of the string is greater than the largest string supported by the platform
   * @throws IndexOutOfBoundsException if `offset < 0`
   * @throws IndexOutOfBoundsException if no string terminator (e.g. `'\0'`) is present in this segment between the given `offset` and the end of this segment.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   */
  public String getString(long offset);

  /**
   * Reads a null-terminated string from this segment at the given offset, using the provided charset.
   * @param offset offset in bytes (relative to this segment address) at which this access operation will occur
   * @param charset the charset used to `decode` the string bytes. The `charset` must be a `standard charset`
   * @return a Java string constructed from the bytes read from the given starting address up to (but not including) the first `'\0'` terminator character (assuming one is found)
   * @throws IllegalArgumentException if the size of the string is greater than the largest string supported by the platform
   * @throws IndexOutOfBoundsException if `offset < 0`
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `charset` is not a `standard charset`
   */
  public String getString(long offset, Charset charset);

  /**
   * Reads a string from this segment at the given offset, using the provided length and charset.
   * @param offset offset in bytes (relative to this segment address) at which this access operation will occur
   * @param charset the charset used to `decode` the string bytes
   * @param byteLength length, in bytes, of the region of memory to read and decode into a string
   * @return a Java string constructed from the bytes read from the given starting address up to the given length
   * @throws IllegalArgumentException if the size of the string is greater than the largest string supported by the platform
   * @throws IndexOutOfBoundsException if `offset < 0`
   * @throws IndexOutOfBoundsException if `offset > byteSize() - byteLength`
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `byteLength < 0`
   */
  public String getString(long offset, Charset charset, long byteLength);

  /**
   * Writes the given string into this segment at the given offset, converting it to a null-terminated byte sequence using the `UTF-8` charset.
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur, the final address of this write operation can be expressed as `address() + offset`.
   * @param str the Java string to be written into this segment
   * @throws IndexOutOfBoundsException if `offset < 0`
   * @throws IndexOutOfBoundsException if `offset > byteSize() - (B + 1)`, where `B` is the size, in bytes, of the string encoded using UTF-8 charset `str.getBytes(StandardCharsets.UTF_8).length`)
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setString(long offset, String str);

  /**
   * Writes the given string into this segment at the given offset, converting it to a null-terminated byte sequence using the provided charset.
   * @param offset offset in bytes (relative to this segment address) at which this access operation will occur, the final address of this write operation can be expressed as `address() + offset`
   * @param str the Java string to be written into this segment
   * @param charset the charset used to `encode` the string bytes. The `charset` must be a `standard charset`
   * @throws IndexOutOfBoundsException if `offset < 0`
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `charset` is not a `standard charset`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setString(long offset, String str, Charset charset);

  /**
   * Creates a memory segment that is backed by the same region of memory that backs the given `Buffer` instance.
   * @param buffer the buffer instance to be turned into a new memory segment
   * @return a memory segment, derived from the given buffer instance
   */
  public static MemorySegment ofBuffer(Buffer buffer);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given byte array.
   * @param byteArray the primitive array backing the heap memory segment
   * @return a heap memory segment backed by a byte array
   */
  public static MemorySegment ofArray(byte[] byteArray);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given char array.
   * @param charArray the primitive array backing the heap segment
   * @return a heap memory segment backed by a char array
   */
  public static MemorySegment ofArray(char[] charArray);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given short array.
   * @param shortArray the primitive array backing the heap segment
   * @return a heap memory segment backed by a short array
   */
  public static MemorySegment ofArray(short[] shortArray);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given int array.
   * @param intArray the primitive array backing the heap segment
   * @return a heap memory segment backed by an int array
   */
  public static MemorySegment ofArray(int[] intArray);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given float array.
   * @param floatArray the primitive array backing the heap segment
   * @return a heap memory segment backed by a float array
   */
  public static MemorySegment ofArray(float[] floatArray);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given long array.
   * @param longArray the primitive array backing the heap segment
   * @return a heap memory segment backed by a long array
   */
  public static MemorySegment ofArray(long[] longArray);

  /**
   * Creates a heap segment backed by the on-heap region of memory that holds the given double array.
   * @param doubleArray the primitive array backing the heap segment
   * @return a heap memory segment backed by a double array
   */
  public static MemorySegment ofArray(double[] doubleArray);

  /**
   * A zero-length native segment modelling the `NULL` address.
   */
  public static final MemorySegment NULL;

  /**
   * Creates a zero-length native segment from the given `address value`.
   * @param address the address of the returned native segment
   * @return a zero-length native segment with the given address
   */
  public static MemorySegment ofAddress(long address);

  /**
   * Performs a bulk copy from source segment to destination segment.
   * @param srcSegment the source segment
   * @param srcOffset the starting offset, in bytes, of the source segment
   * @param dstSegment the destination segment
   * @param dstOffset the starting offset, in bytes, of the destination segment
   * @param bytes the number of bytes to be copied
   * @throws IllegalStateException if the `scope` associated with `srcSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `srcSegment.isAccessibleBy(T) == false`
   * @throws IllegalStateException if the `scope` associated with `dstSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `dstSegment.isAccessibleBy(T) == false`
   * @throws IndexOutOfBoundsException if `srcOffset > srcSegment.byteSize() - bytes`
   * @throws IndexOutOfBoundsException if `dstOffset > dstSegment.byteSize() - bytes`
   * @throws IndexOutOfBoundsException if either `srcOffset`, `dstOffset` or `bytes` are `< 0`
   * @throws IllegalArgumentException if `dstSegment` is `read-only`
   */
  public static void copy(MemorySegment srcSegment, long srcOffset, MemorySegment dstSegment, long dstOffset, long bytes);

  /**
   * Performs a bulk copy from source segment to destination segment.
   * @param srcSegment the source segment
   * @param srcElementLayout the element layout associated with the source segment
   * @param srcOffset the starting offset, in bytes, of the source segment
   * @param dstSegment the destination segment
   * @param dstElementLayout the element layout associated with the destination segment
   * @param dstOffset the starting offset, in bytes, of the destination segment
   * @param elementCount the number of elements to be copied
   * @throws IllegalArgumentException if the element layouts have different sizes, if the source (resp. destination) segment/offset are incompatible with the alignment constraint in the source (resp. destination) element layout
   * @throws IllegalArgumentException if `srcElementLayout.byteAlignment() > srcElementLayout.byteSize()`
   * @throws IllegalArgumentException if `dstElementLayout.byteAlignment() > dstElementLayout.byteSize()`
   * @throws IllegalStateException if the `scope` associated with `srcSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `srcSegment.isAccessibleBy(T) == false`
   * @throws IllegalStateException if the `scope` associated with `dstSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `dstSegment.isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `dstSegment` is `read-only`
   * @throws IndexOutOfBoundsException if `elementCount * srcLayout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `elementCount * dtsLayout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `srcOffset > srcSegment.byteSize() - (elementCount * srcLayout.byteSize())`
   * @throws IndexOutOfBoundsException if `dstOffset > dstSegment.byteSize() - (elementCount * dstLayout.byteSize())`
   * @throws IndexOutOfBoundsException if either `srcOffset`, `dstOffset` or `elementCount` are `< 0`
   */
  public static void copy(MemorySegment srcSegment, ValueLayout srcElementLayout, long srcOffset, MemorySegment dstSegment, ValueLayout dstElementLayout, long dstOffset, long elementCount);

  /**
   * Reads a byte from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @return a byte value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public byte get(ValueLayout.OfByte layout, long offset);

  /**
   * Writes a byte into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @param value the byte value to be written.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfByte layout, long offset, byte value);

  /**
   * Reads a boolean from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a boolean value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public boolean get(ValueLayout.OfBoolean layout, long offset);

  /**
   * Writes a boolean into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @param value the boolean value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfBoolean layout, long offset, boolean value);

  /**
   * Reads a char from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a char value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public char get(ValueLayout.OfChar layout, long offset);

  /**
   * Writes a char into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @param value the char value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfChar layout, long offset, char value);

  /**
   * Reads a short from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a short value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public short get(ValueLayout.OfShort layout, long offset);

  /**
   * Writes a short into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @param value the short value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfShort layout, long offset, short value);

  /**
   * Reads an int from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @return an int value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public int get(ValueLayout.OfInt layout, long offset);

  /**
   * Writes an int into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @param value the int value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfInt layout, long offset, int value);

  /**
   * Reads a float from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a float value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public float get(ValueLayout.OfFloat layout, long offset);

  /**
   * Writes a float into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @param value the float value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfFloat layout, long offset, float value);

  /**
   * Reads a long from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @return a long value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public long get(ValueLayout.OfLong layout, long offset);

  /**
   * Writes a long into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @param value the long value to be written.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfLong layout, long offset, long value);

  /**
   * Reads a double from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a double value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public double get(ValueLayout.OfDouble layout, long offset);

  /**
   * Writes a double into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @param value the double value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(ValueLayout.OfDouble layout, long offset, double value);

  /**
   * Reads an address from this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be read
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur
   * @return a native segment wrapping an address read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if provided address layout has a `target layout` `T`, and the address of the returned segment incompatible with the alignment constraint in `T`
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   */
  public MemorySegment get(AddressLayout layout, long offset);

  /**
   * Writes an address into this segment at the given offset, with the given layout.
   * @param layout the layout of the region of memory to be written
   * @param offset the offset in bytes (relative to this segment address) at which this access operation will occur.
   * @param value the address value to be written.
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IndexOutOfBoundsException if `offset > byteSize() - layout.byteSize()` or `offset < 0`
   * @throws IllegalArgumentException if `value` is not a `native` segment
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void set(AddressLayout layout, long offset, MemorySegment value);

  /**
   * Reads a byte from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a byte value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public byte getAtIndex(ValueLayout.OfByte layout, long index);

  /**
   * Reads a boolean from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a boolean value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public boolean getAtIndex(ValueLayout.OfBoolean layout, long index);

  /**
   * Reads a char from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a char value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public char getAtIndex(ValueLayout.OfChar layout, long index);

  /**
   * Writes a char into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the char value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfChar layout, long index, char value);

  /**
   * Reads a short from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a short value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public short getAtIndex(ValueLayout.OfShort layout, long index);

  /**
   * Writes a byte into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the short value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfByte layout, long index, byte value);

  /**
   * Writes a boolean into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the short value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfBoolean layout, long index, boolean value);

  /**
   * Writes a short into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the short value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfShort layout, long index, short value);

  /**
   * Reads an int from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read.
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return an int value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public int getAtIndex(ValueLayout.OfInt layout, long index);

  /**
   * Writes an int into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the int value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfInt layout, long index, int value);

  /**
   * Reads a float from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a float value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public float getAtIndex(ValueLayout.OfFloat layout, long index);

  /**
   * Writes a float into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the float value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfFloat layout, long index, float value);

  /**
   * Reads a long from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a long value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public long getAtIndex(ValueLayout.OfLong layout, long index);

  /**
   * Writes a long into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the long value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfLong layout, long index, long value);

  /**
   * Reads a double from this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a double value read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public double getAtIndex(ValueLayout.OfDouble layout, long index);

  /**
   * Writes a double into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the double value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(ValueLayout.OfDouble layout, long index, double value);

  /**
   * Reads an address from this segment at the given at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be read
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @return a native segment wrapping an address read from this segment
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout.
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IllegalArgumentException if provided address layout has a `target layout` `T`, and the address of the returned segment is incompatible with the alignment constraint in `T`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   */
  public MemorySegment getAtIndex(AddressLayout layout, long index);

  /**
   * Writes an address into this segment at the given index, scaled by the given layout size.
   * @param layout the layout of the region of memory to be written
   * @param index a logical index. The offset in bytes (relative to this segment address) at which the access operation will occur can be expressed as `(index * layout.byteSize())`.
   * @param value the address value to be written
   * @throws IllegalStateException if the `scope` associated with this segment is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if the access operation is incompatible with the alignment constraint in the provided layout.
   * @throws IllegalArgumentException if `layout.byteAlignment() > layout.byteSize()`
   * @throws IndexOutOfBoundsException if `index * layout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `index * layout.byteSize() > byteSize() - layout.byteSize()` or `index < 0`
   * @throws IllegalArgumentException if `value` is not a `native` segment
   * @throws IllegalArgumentException if this segment is `read-only`
   */
  public void setAtIndex(AddressLayout layout, long index, MemorySegment value);

  /**
   * Compares the specified object with this memory segment for equality.
   * @param that the object to be compared for equality with this memory segment
   * @return `true` if the specified object is equal to this memory segment
   */
  public boolean equals(Object that);

  /**
   * Returns the hash code value for this memory segment.
   */
  public int hashCode();

  /**
   * Copies a number of elements from a source memory segment to a destination array.
   * @param srcSegment the source segment
   * @param srcLayout the source element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element
   * @param srcOffset the starting offset, in bytes, of the source segment
   * @param dstArray the destination array
   * @param dstIndex the starting index of the destination array
   * @param elementCount the number of array elements to be copied
   * @throws IllegalStateException if the `scope` associated with `srcSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `srcSegment.isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `dstArray` is not an array, or if it is an array but whose type is not supported
   * @throws IllegalArgumentException if the destination array component type does not match `srcLayout.carrier()`
   * @throws IllegalArgumentException if `offset` is incompatible with the alignment constraint in the source element layout
   * @throws IllegalArgumentException if `srcLayout.byteAlignment() > srcLayout.byteSize()`
   * @throws IndexOutOfBoundsException if `elementCount * srcLayout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `srcOffset > srcSegment.byteSize() - (elementCount * srcLayout.byteSize())`
   * @throws IndexOutOfBoundsException if `dstIndex > dstArray.length - elementCount`
   * @throws IndexOutOfBoundsException if either `srcOffset`, `dstIndex` or `elementCount` are `< 0`
   */
  public static void copy(MemorySegment srcSegment, ValueLayout srcLayout, long srcOffset, Object dstArray, int dstIndex, int elementCount);

  /**
   * Copies a number of elements from a source array to a destination memory segment.
   * @param srcArray the source array
   * @param srcIndex the starting index of the source array
   * @param dstSegment the destination segment
   * @param dstLayout the destination element layout. If the byte order associated with the layout is different from the `native order`, a byte swap operation will be performed on each array element.
   * @param dstOffset the starting offset, in bytes, of the destination segment
   * @param elementCount the number of array elements to be copied
   * @throws IllegalStateException if the `scope` associated with `dstSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `dstSegment.isAccessibleBy(T) == false`
   * @throws IllegalArgumentException if `srcArray` is not an array, or if it is an array but whose type is not supported
   * @throws IllegalArgumentException if the source array component type does not match `srcLayout.carrier()`
   * @throws IllegalArgumentException if `offset` is incompatible with the alignment constraint in the source element layout
   * @throws IllegalArgumentException if `dstLayout.byteAlignment() > dstLayout.byteSize()`
   * @throws IllegalArgumentException if `dstSegment` is `read-only`
   * @throws IndexOutOfBoundsException if `elementCount * dstLayout.byteSize()` overflows
   * @throws IndexOutOfBoundsException if `dstOffset > dstSegment.byteSize() - (elementCount * dstLayout.byteSize())`
   * @throws IndexOutOfBoundsException if `srcIndex > srcArray.length - elementCount`
   * @throws IndexOutOfBoundsException if either `srcIndex`, `dstOffset` or `elementCount` are `< 0`
   */
  public static void copy(Object srcArray, int srcIndex, MemorySegment dstSegment, ValueLayout dstLayout, long dstOffset, int elementCount);

  /**
   * Copies the byte sequence of the given string encoded using the provided charset to the destination segment.
   * @param src the Java string to be written into the destination segment
   * @param dstEncoding the charset used to `encode` the string bytes.
   * @param srcIndex the starting character index of the source string
   * @param dst the destination segment
   * @param dstOffset the starting offset, in bytes, of the destination segment
   * @param numChars the number of characters to be copied
   * @throws IllegalStateException if the `scope` associated with `dst` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `dst.isAccessibleBy(T) == false`
   * @throws IndexOutOfBoundsException if either `srcIndex`, `numChars`, or `dstOffset` are `< 0`
   * @throws IndexOutOfBoundsException if `srcIndex > src.length() - numChars`
   * @throws IllegalArgumentException if `dst` is `read-only`
   * @throws IndexOutOfBoundsException if `dstOffset > dstSegment.byteSize() - B` where `B` is the size, in bytes, of the substring of `src` encoded using the given charset
   * @return the number of copied bytes.
   */
  public static long copy(String src, Charset dstEncoding, int srcIndex, MemorySegment dst, long dstOffset, int numChars);

  /**
   * Finds and returns the relative offset, in bytes, of the first mismatch between the source and the destination segments.
   * @param srcSegment the source segment.
   * @param srcFromOffset the offset (inclusive) of the first byte in the source segment to be tested
   * @param srcToOffset the offset (exclusive) of the last byte in the source segment to be tested
   * @param dstSegment the destination segment
   * @param dstFromOffset the offset (inclusive) of the first byte in the destination segment to be tested
   * @param dstToOffset the offset (exclusive) of the last byte in the destination segment to be tested
   * @return the relative offset, in bytes, of the first mismatch between the source and destination segments, otherwise -1 if no mismatch
   * @throws IllegalStateException if the `scope` associated with `srcSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `srcSegment.isAccessibleBy(T) == false`
   * @throws IllegalStateException if the `scope` associated with `dstSegment` is not `alive`
   * @throws WrongThreadException if this method is called from a thread `T`, such that `dstSegment.isAccessibleBy(T) == false`
   * @throws IndexOutOfBoundsException if `srcFromOffset < 0`, `srcToOffset < srcFromOffset` or `srcToOffset > srcSegment.byteSize()`
   * @throws IndexOutOfBoundsException if `dstFromOffset < 0`, `dstToOffset < dstFromOffset` or `dstToOffset > dstSegment.byteSize()`
   */
  public static long mismatch(MemorySegment srcSegment, long srcFromOffset, long srcToOffset, MemorySegment dstSegment, long dstFromOffset, long dstToOffset);
}
