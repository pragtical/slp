import java.nio.channels.AsynchronousFileChannel;

/**
 * An asynchronous channel for reading, writing, and manipulating a file.
 */
public class AsynchronousFileChannel extends AsynchronousChannel {

  /**
   * Opens or creates a file for reading and/or writing, returning an asynchronous file channel to access the file.
   * @param file The path of the file to open or create
   * @param options Options specifying how the file is opened
   * @param executor The thread pool or `null` to associate the channel with the default thread pool
   * @param attrs An optional list of file attributes to set atomically when creating the file
   * @return A new asynchronous file channel
   * @throws IllegalArgumentException If the set contains an invalid combination of options
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousFileChannel open(Path file, Set<? extends OpenOption> options, ExecutorService executor, FileAttribute<?>... attrs);

  /**
   * Opens or creates a file for reading and/or writing, returning an asynchronous file channel to access the file.
   * @param file The path of the file to open or create
   * @param options Options specifying how the file is opened
   * @return A new asynchronous file channel
   * @throws IllegalArgumentException If the set contains an invalid combination of options
   * @throws UnsupportedOperationException If the `file` is associated with a provider that does not support creating file channels, or an unsupported open option is specified
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public static AsynchronousFileChannel open(Path file, OpenOption... options);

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
  public AsynchronousFileChannel truncate(long size);

  /**
   * Forces any updates to this channel's file to be written to the storage device that contains it.
   * @param metaData If `true` then this method is required to force changes to both the file's content and metadata to be written to storage; otherwise, it need only force content changes to be written
   * @throws ClosedChannelException If this channel is closed
   * @throws IOException If some other I/O error occurs
   */
  public void force(boolean metaData);

  /**
   * Acquires a lock on the given region of this channel's file.
   * @param position The position at which the locked region is to start; must be non-negative
   * @param shared `true` to request a shared lock, in which case this channel must be open for reading (and possibly writing); `false` to request an exclusive lock, in which case this channel must be open for writing (and possibly reading)
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or there is already a pending attempt to lock an overlapping region
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws NonReadableChannelException If `shared` is true but this channel was not opened for reading
   * @throws NonWritableChannelException If `shared` is false but this channel was not opened for writing
   */
  public void lock(long position, long size, boolean shared, A attachment, CompletionHandler<FileLock, ? super A> handler);

  /**
   * Acquires an exclusive lock on this channel's file.
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws OverlappingFileLockException If a lock is already held by this Java virtual machine, or there is already a pending attempt to lock a region
   * @throws NonWritableChannelException If this channel was not opened for writing
   */
  public void lock(A attachment, CompletionHandler<FileLock, ? super A> handler);

  /**
   * Acquires a lock on the given region of this channel's file.
   * @param position The position at which the locked region is to start; must be non-negative
   * @param shared `true` to request a shared lock, in which case this channel must be open for reading (and possibly writing); `false` to request an exclusive lock, in which case this channel must be open for writing (and possibly reading)
   * @return a `Future` object representing the pending result
   * @throws OverlappingFileLockException If a lock is already held by this Java virtual machine, or there is already a pending attempt to lock a region
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws NonReadableChannelException If `shared` is true but this channel was not opened for reading
   * @throws NonWritableChannelException If `shared` is false but this channel was not opened for writing
   */
  public Future<FileLock> lock(long position, long size, boolean shared);

  /**
   * Acquires an exclusive lock on this channel's file.
   * @return a `Future` object representing the pending result
   * @throws OverlappingFileLockException If a lock is already held by this Java virtual machine, or there is already a pending attempt to lock a region
   * @throws NonWritableChannelException If this channel was not opened for writing
   */
  public Future<FileLock> lock();

  /**
   * Attempts to acquire a lock on the given region of this channel's file.
   * @param position The position at which the locked region is to start; must be non-negative
   * @param shared `true` to request a shared lock, `false` to request an exclusive lock
   * @return A lock object representing the newly-acquired lock, or `null` if the lock could not be acquired because another program holds an overlapping lock
   * @throws IllegalArgumentException If the preconditions on the parameters do not hold
   * @throws ClosedChannelException If this channel is closed
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or if another thread is already blocked in this method and is attempting to lock an overlapping region of the same file
   * @throws NonReadableChannelException If `shared` is true but this channel was not opened for reading
   * @throws NonWritableChannelException If `shared` is false but this channel was not opened for writing
   * @throws IOException If some other I/O error occurs
   */
  public FileLock tryLock(long position, long size, boolean shared);

  /**
   * Attempts to acquire an exclusive lock on this channel's file.
   * @return A lock object representing the newly-acquired lock, or `null` if the lock could not be acquired because another program holds an overlapping lock
   * @throws ClosedChannelException If this channel is closed
   * @throws OverlappingFileLockException If a lock that overlaps the requested region is already held by this Java virtual machine, or if another thread is already blocked in this method and is attempting to lock an overlapping region
   * @throws NonWritableChannelException If `shared` is false but this channel was not opened for writing
   * @throws IOException If some other I/O error occurs
   */
  public FileLock tryLock();

  /**
   * Reads a sequence of bytes from this channel into the given buffer, starting at the given file position.
   * @param dst The buffer into which bytes are to be transferred
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws IllegalArgumentException If the position is negative, or the buffer is read-only or a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws NonReadableChannelException If this channel was not opened for reading
   */
  public void read(ByteBuffer dst, long position, A attachment, CompletionHandler<Integer, ? super A> handler);

  /**
   * Reads a sequence of bytes from this channel into the given buffer, starting at the given file position.
   * @param dst The buffer into which bytes are to be transferred
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @return A `Future` object representing the pending result
   * @throws IllegalArgumentException If the position is negative, or the buffer is read-only or a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws NonReadableChannelException If this channel was not opened for reading
   */
  public Future<Integer> read(ByteBuffer dst, long position);

  /**
   * Writes a sequence of bytes to this channel from the given buffer, starting at the given file position.
   * @param src The buffer from which bytes are to be transferred
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @param attachment The object to attach to the I/O operation; can be `null`
   * @param handler The handler for consuming the result
   * @throws IllegalArgumentException If the position is negative or the buffer is a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws NonWritableChannelException If this channel was not opened for writing
   */
  public void write(ByteBuffer src, long position, A attachment, CompletionHandler<Integer, ? super A> handler);

  /**
   * Writes a sequence of bytes to this channel from the given buffer, starting at the given file position.
   * @param src The buffer from which bytes are to be transferred
   * @param position The file position at which the transfer is to begin; must be non-negative
   * @return A `Future` object representing the pending result
   * @throws IllegalArgumentException If the position is negative or the buffer is a view of a `MemorySegment` allocated from a `thread-confined arena`
   * @throws NonWritableChannelException If this channel was not opened for writing
   */
  public Future<Integer> write(ByteBuffer src, long position);
}
