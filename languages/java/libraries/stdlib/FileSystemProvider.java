import java.nio.file.spi.FileSystemProvider;

/**
 * Service-provider class for file systems.
 */
public class FileSystemProvider {

  /**
   * Returns a list of the installed file system providers.
   * @return An unmodifiable list of the installed file system providers. The list contains at least one element, that is the default file system provider
   * @throws ServiceConfigurationError When an error occurs while loading a service provider
   */
  public static List<FileSystemProvider> installedProviders();

  /**
   * Returns the URI scheme that identifies this provider.
   * @return The URI scheme
   */
  public String getScheme();

  /**
   * Constructs a new `FileSystem` object identified by a URI.
   * @param uri URI reference
   * @param env A map of provider specific properties to configure the file system; may be empty
   * @return A new file system
   * @throws IllegalArgumentException If the pre-conditions for the `uri` parameter aren't met, or the `env` parameter does not contain properties required by the provider, or a property value is invalid
   * @throws IOException An I/O error occurs creating the file system
   * @throws FileSystemAlreadyExistsException If the file system has already been created
   */
  public FileSystem newFileSystem(URI uri, Map<String, ?> env);

  /**
   * Returns an existing `FileSystem` created by this provider.
   * @param uri URI reference
   * @return The file system
   * @throws IllegalArgumentException If the pre-conditions for the `uri` parameter aren't met
   * @throws FileSystemNotFoundException If the file system does not exist
   */
  public FileSystem getFileSystem(URI uri);

  /**
   * Return a `Path` object by converting the given `URI`.
   * @param uri The URI to convert
   * @return The resulting `Path`
   * @throws IllegalArgumentException If the URI scheme does not identify this provider or other preconditions on the uri parameter do not hold
   * @throws FileSystemNotFoundException The file system, identified by the URI, does not exist and cannot be created automatically
   */
  public Path getPath(URI uri);

  /**
   * Constructs a new `FileSystem` to access the contents of a file as a file system.
   * @param path The path to the file
   * @param env A map of provider specific properties to configure the file system; may be empty
   * @return A new file system
   * @throws UnsupportedOperationException If this provider does not support access to the contents as a file system or it does not recognize the file type of the given file
   * @throws IllegalArgumentException If the `env` parameter does not contain properties required by the provider, or a property value is invalid
   * @throws IOException If an I/O error occurs
   */
  public FileSystem newFileSystem(Path path, Map<String, ?> env);

  /**
   * Opens a file, returning an input stream to read from the file.
   * @param path the path to the file to open
   * @param options options specifying how the file is opened
   * @return a new input stream
   * @throws IllegalArgumentException if an invalid combination of options is specified
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws IOException if an I/O error occurs
   */
  public InputStream newInputStream(Path path, OpenOption... options);

  /**
   * Opens or creates a file, returning an output stream that may be used to write bytes to the file.
   * @param path the path to the file to open or create
   * @param options options specifying how the file is opened
   * @return a new output stream
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws IOException if an I/O error occurs
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified (optional specific exception)
   */
  public OutputStream newOutputStream(Path path, OpenOption... options);

  /**
   * Opens or creates a file for reading and/or writing, returning a file channel to access the file.
   * @param path the path of the file to open or create
   * @param options options specifying how the file is opened
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return a new file channel
   * @throws IllegalArgumentException If the set contains an invalid combination of options
   * @throws UnsupportedOperationException If this provider that does not support creating file channels, or an unsupported open option or file attribute is specified
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public FileChannel newFileChannel(Path path, Set<? extends OpenOption> options, FileAttribute<?>... attrs);

  /**
   * Opens or creates a file for reading and/or writing, returning an asynchronous file channel to access the file.
   * @param path the path of the file to open or create
   * @param options options specifying how the file is opened
   * @param executor the thread pool or `null` to associate the channel with the default thread pool
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return a new asynchronous file channel
   * @throws IllegalArgumentException If the set contains an invalid combination of options
   * @throws UnsupportedOperationException If this provider that does not support creating asynchronous file channels, or an unsupported open option or file attribute is specified
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public AsynchronousFileChannel newAsynchronousFileChannel(Path path, Set<? extends OpenOption> options, ExecutorService executor, FileAttribute<?>... attrs);

  /**
   * Opens or creates a file, returning a seekable byte channel to access the file.
   * @param path the path to the file to open or create
   * @param options options specifying how the file is opened
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return a new seekable byte channel
   * @throws IllegalArgumentException if the set contains an invalid combination of options
   * @throws UnsupportedOperationException if an unsupported open option is specified or the array contains attributes that cannot be set atomically when creating the file
   * @throws FileAlreadyExistsException If a file of that name already exists and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public SeekableByteChannel newByteChannel(Path path, Set<? extends OpenOption> options, FileAttribute<?>... attrs);

  /**
   * Opens a directory, returning a `DirectoryStream` to iterate over the entries in the directory.
   * @param dir the path to the directory
   * @param filter the directory stream filter
   * @return a new and open `DirectoryStream` object
   * @throws NotDirectoryException if the file could not otherwise be opened because it is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public DirectoryStream<Path> newDirectoryStream(Path dir, DirectoryStream.Filter<? super Path> filter);

  /**
   * Creates a new directory.
   * @param dir the directory to create
   * @param attrs an optional list of file attributes to set atomically when creating the directory
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws FileAlreadyExistsException if a directory could not otherwise be created because a file of that name already exists (optional specific exception)
   * @throws IOException if an I/O error occurs or the parent directory does not exist
   */
  public void createDirectory(Path dir, FileAttribute<?>... attrs);

  /**
   * Creates a symbolic link to a target.
   * @param link the path of the symbolic link to create
   * @param target the target of the symbolic link
   * @param attrs the array of attributes to set atomically when creating the symbolic link
   * @throws UnsupportedOperationException if the implementation does not support symbolic links or the array contains an attribute that cannot be set atomically when creating the symbolic link
   * @throws FileAlreadyExistsException if a file with the name already exists (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void createSymbolicLink(Path link, Path target, FileAttribute<?>... attrs);

  /**
   * Creates a new link (directory entry) for an existing file.
   * @param link the link (directory entry) to create
   * @param existing a path to an existing file
   * @throws UnsupportedOperationException if the implementation does not support adding an existing file to a directory
   * @throws FileAlreadyExistsException if the entry could not otherwise be created because a file of that name already exists (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void createLink(Path link, Path existing);

  /**
   * Deletes a file.
   * @param path the path to the file to delete
   * @throws NoSuchFileException if the file does not exist (optional specific exception)
   * @throws DirectoryNotEmptyException if the file is a directory and could not otherwise be deleted because the directory is not empty (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void delete(Path path);

  /**
   * Deletes a file if it exists.
   * @param path the path to the file to delete
   * @return `true` if the file was deleted by this method; `false` if the file could not be deleted because it did not exist
   * @throws DirectoryNotEmptyException if the file is a directory and could not otherwise be deleted because the directory is not empty (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public boolean deleteIfExists(Path path);

  /**
   * Reads the target of a symbolic link.
   * @param link the path to the symbolic link
   * @return The target of the symbolic link
   * @throws UnsupportedOperationException if the implementation does not support symbolic links
   * @throws NotLinkException if the target could otherwise not be read because the file is not a symbolic link (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public Path readSymbolicLink(Path link);

  /**
   * Copy a file to a target file.
   * @param source the path to the file to copy
   * @param target the path to the target file
   * @param options options specifying how the copy should be done
   * @throws UnsupportedOperationException if the array contains a copy option that is not supported
   * @throws FileAlreadyExistsException if the target file exists but cannot be replaced because the `REPLACE_EXISTING` option is not specified (optional specific exception)
   * @throws DirectoryNotEmptyException the `REPLACE_EXISTING` option is specified but the file cannot be replaced because it is a non-empty directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void copy(Path source, Path target, CopyOption... options);

  /**
   * Move or rename a file to a target file.
   * @param source the path to the file to move
   * @param target the path to the target file
   * @param options options specifying how the move should be done
   * @throws UnsupportedOperationException if the array contains a copy option that is not supported
   * @throws FileAlreadyExistsException if the target file exists but cannot be replaced because the `REPLACE_EXISTING` option is not specified (optional specific exception)
   * @throws DirectoryNotEmptyException the `REPLACE_EXISTING` option is specified but the file cannot be replaced because it is a non-empty directory (optional specific exception)
   * @throws AtomicMoveNotSupportedException if the options array contains the `ATOMIC_MOVE` option but the file cannot be moved as an atomic file system operation.
   * @throws IOException if an I/O error occurs
   */
  public void move(Path source, Path target, CopyOption... options);

  /**
   * Tests if two paths locate the same file.
   * @param path one path to the file
   * @param path2 the other path
   * @return `true` if, and only if, the two paths locate the same file
   * @throws IOException if an I/O error occurs
   */
  public boolean isSameFile(Path path, Path path2);

  /**
   * Tells whether or not a file is considered hidden.
   * @param path the path to the file to test
   * @return `true` if the file is considered hidden
   * @throws IOException if an I/O error occurs
   */
  public boolean isHidden(Path path);

  /**
   * Returns the `FileStore` representing the file store where a file is located.
   * @param path the path to the file
   * @return the file store where the file is stored
   * @throws IOException if an I/O error occurs
   */
  public FileStore getFileStore(Path path);

  /**
   * Checks the existence, and optionally the accessibility, of a file.
   * @param path the path to the file to check
   * @param modes The access modes to check; may have zero elements
   * @throws UnsupportedOperationException an implementation is required to support checking for `READ`, `WRITE`, and `EXECUTE` access. This exception is specified to allow for the `Access` enum to be extended in future releases.
   * @throws NoSuchFileException if a file does not exist (optional specific exception)
   * @throws AccessDeniedException the requested access would be denied or the access cannot be determined because the Java virtual machine has insufficient privileges or other reasons. (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public void checkAccess(Path path, AccessMode... modes);

  /**
   * Returns a file attribute view of a given type.
   * @param path the path to the file
   * @param type the `Class` object corresponding to the file attribute view
   * @param options options indicating how symbolic links are handled
   * @return a file attribute view of the specified type, or `null` if the attribute view type is not available
   */
  public V getFileAttributeView(Path path, Class<V> type, LinkOption... options);

  /**
   * Reads a file's attributes as a bulk operation.
   * @param path the path to the file
   * @param type the `Class` of the file attributes required to read
   * @param options options indicating how symbolic links are handled
   * @return the file attributes
   * @throws UnsupportedOperationException if an attributes of the given type are not supported
   * @throws IOException if an I/O error occurs
   */
  public A readAttributes(Path path, Class<A> type, LinkOption... options);

  /**
   * Reads a set of file attributes as a bulk operation.
   * @param path the path to the file
   * @param attributes the attributes to read
   * @param options options indicating how symbolic links are handled
   * @return a map of the attributes returned; may be empty. The map's keys are the attribute names, its values are the attribute values
   * @throws UnsupportedOperationException if the attribute view is not available
   * @throws IllegalArgumentException if no attributes are specified or an unrecognized attributes is specified
   * @throws IOException If an I/O error occurs
   */
  public Map<String, Object> readAttributes(Path path, String attributes, LinkOption... options);

  /**
   * Sets the value of a file attribute.
   * @param path the path to the file
   * @param attribute the attribute to set
   * @param value the attribute value
   * @param options options indicating how symbolic links are handled
   * @throws UnsupportedOperationException if the attribute view is not available
   * @throws IllegalArgumentException if the attribute name is not specified, or is not recognized, or the attribute value is of the correct type but has an inappropriate value
   * @throws ClassCastException If the attribute value is not of the expected type or is a collection containing elements that are not of the expected type
   * @throws IOException If an I/O error occurs
   */
  public void setAttribute(Path path, String attribute, Object value, LinkOption... options);

  /**
   * Tests whether a file exists.
   * @param path the path to the file to test
   * @param options options indicating how symbolic links are handled
   * @return `true` if the file exists; `false` if the file does not exist or its existence cannot be determined.
   */
  public boolean exists(Path path, LinkOption... options);

  /**
   * Reads a file's attributes as a bulk operation if it exists.
   * @param path the path to the file
   * @param type the `Class` of the file attributes required to read
   * @param options options indicating how symbolic links are handled
   * @return the file attributes or null if the file does not exist
   * @throws UnsupportedOperationException if an attributes of the given type are not supported
   * @throws IOException if an I/O error occurs
   */
  public A readAttributesIfExists(Path path, Class<A> type, LinkOption... options);
}
