import java.lang.foreign.Arena;

/**
 * An arena controls the lifecycle of native memory segments, providing both flexible allocation and timely deallocation.
 */
public interface Arena extends SegmentAllocator, AutoCloseable {

  /**
   * Creates a new arena that is managed, automatically, by the garbage collector.
   * @return a new arena that is managed, automatically, by the garbage collector
   */
  public static Arena ofAuto();

  /**
   * Returns the global arena.
   */
  public static Arena global();

  /**
   * Returns a new confined arena.
   */
  public static Arena ofConfined();

  /**
   * Returns a new shared arena.
   */
  public static Arena ofShared();

  /**
   * Returns a native memory segment with the given size (in bytes) and alignment constraint (in bytes).
   * @param byteSize the size (in bytes) of the off-heap region of memory backing the native memory segment
   * @param byteAlignment the alignment constraint (in bytes) of the off-heap region of memory backing the native memory segment
   * @return a new native memory segment
   * @throws IllegalArgumentException if `bytesSize < 0`, `byteAlignment <= 0`, or if `byteAlignment` is not a power of 2
   * @throws IllegalStateException if this arena has already been `closed`
   * @throws WrongThreadException if this arena is confined, and this method is called from a thread other than the arena's owner thread
   */
  public MemorySegment allocate(long byteSize, long byteAlignment);

  /**
   * Returns the arena scope.
   */
  public Scope scope();

  /**
   * Closes this arena.
   * @throws IllegalStateException if the arena has already been closed
   * @throws IllegalStateException if a segment associated with this arena is being accessed concurrently, e.g. by a `downcall method handle`
   * @throws WrongThreadException if this arena is confined, and this method is called from a thread other than the arena's owner thread
   * @throws UnsupportedOperationException if this arena cannot be closed explicitly
   * @throws RuntimeException if an exception is thrown while executing a custom cleanup action associated with this arena (e.g. as a result of calling `MemorySegment#reinterpret(long, Arena, Consumer)` or `MemorySegment#reinterpret(Arena, Consumer)`).
   */
  public void close();
}
