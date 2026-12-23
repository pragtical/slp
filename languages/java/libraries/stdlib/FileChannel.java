import java.nio.channels.FileChannel;

/**
 * A channel for reading, writing, mapping, and manipulating a file.
 */
public class FileChannel extends AbstractInterruptibleChannel, SeekableByteChannel, GatheringByteChannel, ScatteringByteChannel {

  /**
   * Opens or creates a file, returning a file channel to access the file.
   * @param path The path of the file to open or create
   * @param options Options specifying how the file is opened
   * @param attrs An optional list of file attributes to set atomically when creating the file
   * @return A new file channel
   * @throws IllegalArgumentException If the set contains an invalid combination of options
   * @throws UnsupportedOperationException If the `path` is associated with a provider that does not support creating file channels, or an unsupported open option is specified, or the array contains an attribute that cannot be set atomically when creating the file
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public static FileChannel open(Path path, Set<? extends OpenOption> options, FileAttribute<?>... attrs);

  /**
   * Opens or creates a file, returning a file channel to access the file.
   * @param path The path of the file to open or create
   * @param options Options specifying how the file is opened
   * @return A new file channel
   * @throws IllegalArgumentException If the set contains an invalid combination of options
   * @throws UnsupportedOperationException If the `path` is associated with a provider that does not support creating file channels, or an unsupported open option is specified
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public static FileChannel open(Path path, OpenOption... options);

  /**
   * Reads a sequence of bytes from this channel into the given buffer.
   */
  public int read(ByteBuffer dst);

  /**
   * Reads a sequence of bytes from this channel into a subsequence of the given buffers.
   */
  public long read(ByteBuffer[] dsts, int offset, int length);

  /**
   * Reads a sequence of bytes from this channel into the given buffers.
   */
  public long read(ByteBuffer[] dsts);

  /**
   * Writes a sequence of bytes to this channel from the given buffer.
   */
  public int write(ByteBuffer src);

  /**
   * Writes a sequence of bytes to this channel from a subsequence of the given buffers.
   */
  public long write(ByteBuffer[] srcs, int offset, int length);

  /**
   * Writes a sequence of bytes to this channel from the given buffers.
   */
  public long write(ByteBuffer[] srcs);

  /**
   * Returns this channel's file position.
   * @return This channel's file position, a non-negative integer counting the number of bytes from the beginning of the file to the current position
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public long position();

  /**
   * Sets this channel's file position.
   * @param newPosition The new position, a non-negative integer counting the number of bytes from the beginning of the file
   * @return This file channel
   * @throws ClosedChannelException If this channel is closed
   * @throws IllegalArgumentException If the new position is negative
   * @throws IOException If some other I/O error occurs
   */
  public FileChannel position(long newPosition);

  /**
   * Returns the current size of this channel's file.
   * @return The current size of this channel's file, measured in bytes
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public long size();

  /**
   * Truncates this channel's file to the given size.
   * @param size The new size, a non-negative byte count
   * @return This file channel
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If this channel is closed
   * @throws IllegalArgumentException If the new size is negative
   * @throws IOException If some other I/O error occurs
   */
  public FileChannel truncate(long size);

  /**
   * Forces any updates to this channel's file to be written to the storage device that contains it.
   * @param metaData If `true` then this method is required to force changes to both the file's content and metadata to be written to storage; otherwise, it need only force content changes to be written
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public void force(boolean metaData);

  /**
   * Transfers bytes from this channel's file to the given writable byte channel.
   * @param position The position within the file at which the transfer is to begin; must be non-negative
   * @param count The maximum number of bytes to be transferred; must be non-negative
   * @param target The target channel
   * @return The number of bytes, possibly zero, that were actually transferred
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws NonReadableChannelException If this channel was not opened for reading
   * @throws NonWritableChannelException If the target channel was not opened for writing
   * @throws ClosedChannelException If either this channel or the target channel is closed
   * @throws AsynchronousCloseException If another thread closes either channel while the transfer is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the transfer is in progress, thereby closing both channels and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public long transferTo(long position, long count, WritableByteChannel target);

  /**
   * Transfers bytes into this channel's file from the given readable byte channel.
   * @param src The source channel
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @param count The maximum number of bytes to be transferred; must be non-negative
   * @return The number of bytes, possibly zero, that were actually transferred
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws NonReadableChannelException If the source channel was not opened for reading
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If either this channel or the source channel is closed
   * @throws AsynchronousCloseException If another thread closes either channel while the transfer is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the transfer is in progress, thereby closing both channels and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public long transferFrom(ReadableByteChannel src, long position, long count);

  /**
   * Reads a sequence of bytes from this channel into the given buffer, starting at the given file position.
   * @param dst The buffer into which bytes are to be transferred
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @return The number of bytes read, possibly zero, or `-1` if the given position is greater than or equal to the file's current size
   * @throws IllegalArgumentException If the position is negative or the buffer is read-only
   * @throws NonReadableChannelException If this channel was not opened for reading
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the read operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the read operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public int read(ByteBuffer dst, long position);

  /**
   * Writes a sequence of bytes to this channel from the given buffer, starting at the given file position.
   * @param src The buffer from which bytes are to be transferred
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @return The number of bytes written, possibly zero
   * @throws IllegalArgumentException If the position is negative
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the write operation is in progress
   * @throws ClosedByInterruptException If another thread interrupts the current thread while the write operation is in progress, thereby closing the channel and setting the current thread's interrupted status
   * @throws IOException If some other I/O error occurs
   */
  public int write(ByteBuffer src, long position);

  /**
   * Maps a region of this channel's file directly into memory.
   * @param mode One of the constants `READ_ONLY`, `READ_WRITE`, or `PRIVATE` defined in the `MapMode` class, according to whether the file is to be mapped read-only, read/write, or privately (copy-on-write), respectively, or an implementation specific map mode
   * @param position The position within the file at which the mapped region is to start; must be non-negative
   * @param size The size of the region to be mapped; must be non-negative and no greater than `java.lang.Integer#MAX_VALUE`
   * @return The mapped byte buffer
   * @throws NonReadableChannelException If the `mode` is `READ_ONLY` or an implementation specific map mode requiring read access, but this channel was not opened for reading
   * @throws NonWritableChannelException If the `mode` is `READ_WRITE`, `PRIVATE` or an implementation specific map mode requiring write access, but this channel was not opened for both reading and writing
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws UnsupportedOperationException If an unsupported map mode is specified
   * @throws IOException If some other I/O error occurs
   */
  public MappedByteBuffer map(MapMode mode, long position, long size);

  /**
   * Maps a region of this channel's file into a new mapped memory segment, with the given offset, size and arena.
   * @param mode The file mapping mode, see `FileChannel#map(FileChannel.MapMode, long, long)`; the mapping mode might affect the behavior of the returned memory mapped segment (see `MemorySegment#force()`)
   * @param offset The offset (expressed in bytes) within the file at which the mapped segment is to start
   * @param size The size (in bytes) of the mapped memory backing the memory segment
   * @param arena The segment arena
   * @return A new mapped memory segment
   * @throws IllegalArgumentException If `offset < 0`, `size < 0` or `offset + size` overflows the range of `long`
   * @throws IllegalStateException If `arena.isAlive() == false`
   * @throws WrongThreadException If `arena` is a confined scoped arena, and this method is called from a thread `T`, other than the scoped arena's owner thread
   * @throws NonReadableChannelException If the `mode` is `READ_ONLY` or an implementation specific map mode requiring read access, but this channel was not opened for reading
   * @throws NonWritableChannelException If the `mode` is `READ_WRITE`, `PRIVATE` or an implementation specific map mode requiring write access, but this channel was not opened for both reading and writing
   * @throws IOException If some other I/O error occurs
   * @throws UnsupportedOperationException If an unsupported map mode is specified
   */
  public MemorySegment map(MapMode mode, long offset, long size, Arena arena);

  /**
   * Acquires a lock on the given region of this channel's file.
   * @param position The position at which the locked region is to start; must be non-negative
   * @param shared `true` to request a shared lock, in which case this channel must be open for reading (and possibly writing); `false` to request an exclusive lock, in which case this channel must be open for writing (and possibly reading)
   * @return A lock object representing the newly-acquired lock
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the invoking thread is blocked in this method
   * @throws FileLockInterruptionException If the invoking thread is interrupted while blocked in this method
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or if another thread is already blocked in this method and is attempting to lock an overlapping region
   * @throws NonReadableChannelException If `shared` is `true` but this channel was not opened for reading
   * @throws NonWritableChannelException If `shared` is `false` but this channel was not opened for writing
   * @throws IOException If some other I/O error occurs
   */
  public FileLock lock(long position, long size, boolean shared);

  /**
   * Acquires an exclusive lock on this channel's file.
   * @return A lock object representing the newly-acquired lock
   * @throws ClosedChannelException If this channel is closed
   * @throws AsynchronousCloseException If another thread closes this channel while the invoking thread is blocked in this method
   * @throws FileLockInterruptionException If the invoking thread is interrupted while blocked in this method
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or if another thread is already blocked in this method and is attempting to lock an overlapping region of the same file
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws IOException If some other I/O error occurs
   */
  public FileLock lock();

  /**
   * Attempts to acquire a lock on the given region of this channel's file.
   * @param position The position at which the locked region is to start; must be non-negative
   * @param shared `true` to request a shared lock, `false` to request an exclusive lock
   * @return A lock object representing the newly-acquired lock, or `null` if the lock could not be acquired because another program holds an overlapping lock
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws ClosedChannelException If this channel is closed
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or if another thread is already blocked in this method and is attempting to lock an overlapping region of the same file
   * @throws NonReadableChannelException If `shared` is `true` but this channel was not opened for reading
   * @throws NonWritableChannelException If `shared` is `false` but this channel was not opened for writing
   * @throws IOException If some other I/O error occurs
   */
  public FileLock tryLock(long position, long size, boolean shared);

  /**
   * Attempts to acquire an exclusive lock on this channel's file.
   * @return A lock object representing the newly-acquired lock, or `null` if the lock could not be acquired because another program holds an overlapping lock
   * @throws ClosedChannelException If this channel is closed
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or if another thread is already blocked in this method and is attempting to lock an overlapping region
   * @throws NonWritableChannelException If this channel was not opened for writing
   * @throws IOException If some other I/O error occurs
   */
  public FileLock tryLock();
}
