import java.nio.file.SecureDirectoryStream;

/**
 * A `DirectoryStream` that defines operations on files that are located relative to an open directory.
 */
public interface SecureDirectoryStream extends DirectoryStream {

  /**
   * Opens the directory identified by the given path, returning a `SecureDirectoryStream` to iterate over the entries in the directory.
   * @param path the path to the directory to open
   * @param options options indicating how symbolic links are handled
   * @return a new and open `SecureDirectoryStream` object
   * @throws ClosedDirectoryStreamException if the directory stream is closed
   * @throws NotDirectoryException if the file could not otherwise be opened because it is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public SecureDirectoryStream<T> newDirectoryStream(T path, LinkOption... options);

  /**
   * Opens or creates a file in this directory, returning a seekable byte channel to access the file.
   * @param path the path of the file to open or create
   * @param options options specifying how the file is opened
   * @param attrs an optional list of attributes to set atomically when creating the file
   * @return the seekable byte channel
   * @throws ClosedDirectoryStreamException if the directory stream is closed
   * @throws IllegalArgumentException if the set contains an invalid combination of options
   * @throws UnsupportedOperationException if an unsupported open option is specified or the array contains attributes that cannot be set atomically when creating the file
   * @throws FileAlreadyExistsException if a file of that name already exists and the `CREATE_NEW` option is specified (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public SeekableByteChannel newByteChannel(T path, Set<? extends OpenOption> options, FileAttribute<?>... attrs);

  /**
   * Deletes a file.
   * @param path the path of the file to delete
   * @throws ClosedDirectoryStreamException if the directory stream is closed
   * @throws NoSuchFileException if the file does not exist (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void deleteFile(T path);

  /**
   * Deletes a directory.
   * @param path the path of the directory to delete
   * @throws ClosedDirectoryStreamException if the directory stream is closed
   * @throws NoSuchFileException if the directory does not exist (optional specific exception)
   * @throws DirectoryNotEmptyException if the directory could not otherwise be deleted because it is not empty (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void deleteDirectory(T path);

  /**
   * Move a file from this directory to another directory.
   * @param srcpath the name of the file to move
   * @param targetdir the destination directory; can be `null`
   * @param targetpath the name to give the file in the destination directory
   * @throws ClosedDirectoryStreamException if this or the target directory stream is closed
   * @throws FileAlreadyExistsException if the file already exists in the target directory and cannot be replaced (optional specific exception)
   * @throws AtomicMoveNotSupportedException if the file cannot be moved as an atomic file system operation
   * @throws IOException if an I/O error occurs
   */
  public void move(T srcpath, SecureDirectoryStream<T> targetdir, T targetpath);

  /**
   * Returns a new file attribute view to access the file attributes of this directory.
   * @param type the `Class` object corresponding to the file attribute view
   * @return a new file attribute view of the specified type bound to this directory stream, or `null` if the attribute view type is not available
   */
  public V getFileAttributeView(Class<V> type);

  /**
   * Returns a new file attribute view to access the file attributes of a file in this directory.
   * @param path the path of the file
   * @param type the `Class` object corresponding to the file attribute view
   * @param options options indicating how symbolic links are handled
   * @return a new file attribute view of the specified type bound to this directory stream, or `null` if the attribute view type is not available
   */
  public V getFileAttributeView(T path, Class<V> type, LinkOption... options);
}
