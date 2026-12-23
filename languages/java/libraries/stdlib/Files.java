import java.nio.file.Files;

/**
 * This class consists exclusively of static methods that operate on files, directories, or other types of files.
 */
public class Files {

  /**
   * Opens a file, returning an input stream to read from the file.
   * @param path the path to the file to open
   * @param options options specifying how the file is opened
   * @return a new input stream
   * @throws IllegalArgumentException if an invalid combination of options is specified
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws IOException if an I/O error occurs
   */
  public static InputStream newInputStream(Path path, OpenOption... options);

  /**
   * Opens or creates a file, returning an output stream that may be used to write bytes to the file.
   * @param path the path to the file to open or create
   * @param options options specifying how the file is opened
   * @return a new output stream
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static OutputStream newOutputStream(Path path, OpenOption... options);

  /**
   * Opens or creates a file, returning a seekable byte channel to access the file.
   * @param path the path to the file to open or create
   * @param options options specifying how the file is opened
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return a new seekable byte channel
   * @throws IllegalArgumentException if the set contains an invalid combination of options
   * @throws UnsupportedOperationException if an unsupported open option is specified or the array contains attributes that cannot be set atomically when creating the file
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static SeekableByteChannel newByteChannel(Path path, Set<? extends OpenOption> options, FileAttribute<?>... attrs);

  /**
   * Opens or creates a file, returning a seekable byte channel to access the file.
   * @param path the path to the file to open or create
   * @param options options specifying how the file is opened
   * @return a new seekable byte channel
   * @throws IllegalArgumentException if the set contains an invalid combination of options
   * @throws UnsupportedOperationException if an unsupported open option is specified
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified and the file is being opened for writing (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static SeekableByteChannel newByteChannel(Path path, OpenOption... options);

  /**
   * Opens a directory, returning a `DirectoryStream` to iterate over all entries in the directory.
   * @param dir the path to the directory
   * @return a new and open `DirectoryStream` object
   * @throws NotDirectoryException if the file could not otherwise be opened because it is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static DirectoryStream<Path> newDirectoryStream(Path dir);

  /**
   * Opens a directory, returning a `DirectoryStream` to iterate over the entries in the directory.
   * @param dir the path to the directory
   * @param glob the glob pattern
   * @return a new and open `DirectoryStream` object
   * @throws java.util.regex.PatternSyntaxException if the pattern is invalid
   * @throws NotDirectoryException if the file could not otherwise be opened because it is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static DirectoryStream<Path> newDirectoryStream(Path dir, String glob);

  /**
   * Opens a directory, returning a `DirectoryStream` to iterate over the entries in the directory.
   * @param dir the path to the directory
   * @param filter the directory stream filter
   * @return a new and open `DirectoryStream` object
   * @throws NotDirectoryException if the file could not otherwise be opened because it is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static DirectoryStream<Path> newDirectoryStream(Path dir, DirectoryStream.Filter<? super Path> filter);

  /**
   * Creates a new and empty file, failing if `path` locates an existing file.
   * @param path the path to the file to create
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return the file
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the file
   * @throws FileAlreadyExistsException if `path` locates an existing file (optional specific exception)
   * @throws IOException if an I/O error occurs or the parent directory does not exist
   */
  public static Path createFile(Path path, FileAttribute<?>... attrs);

  /**
   * Creates a new directory, failing if `dir` locates an existing file.
   * @param dir the directory to create
   * @param attrs an optional list of file attributes to set atomically when creating the directory
   * @return the directory
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws FileAlreadyExistsException if `dir` locates an existing file (optional specific exception)
   * @throws IOException if an I/O error occurs or the parent directory does not exist
   */
  public static Path createDirectory(Path dir, FileAttribute<?>... attrs);

  /**
   * Creates a directory by creating all nonexistent parent directories first.
   * @param dir the directory to create
   * @param attrs an optional list of file attributes to set atomically when creating the directory
   * @return the directory
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws FileAlreadyExistsException if `dir` locates an existing file that is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static Path createDirectories(Path dir, FileAttribute<?>... attrs);

  /**
   * Creates a new empty file in the specified directory, using the given prefix and suffix strings to generate its name.
   * @param dir the path to directory in which to create the file
   * @param prefix the prefix string to be used in generating the file's name; may be `null`
   * @param suffix the suffix string to be used in generating the file's name; may be `null`, in which case "`.tmp`" is used
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return the path to the newly created file that did not exist before this method was invoked
   * @throws IllegalArgumentException if the prefix or suffix parameters cannot be used to generate a candidate file name
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws IOException if an I/O error occurs or `dir` does not exist
   */
  public static Path createTempFile(Path dir, String prefix, String suffix, FileAttribute<?>... attrs);

  /**
   * Creates an empty file in the default temporary-file directory, using the given prefix and suffix to generate its name.
   * @param prefix the prefix string to be used in generating the file's name; may be `null`
   * @param suffix the suffix string to be used in generating the file's name; may be `null`, in which case "`.tmp`" is used
   * @param attrs an optional list of file attributes to set atomically when creating the file
   * @return the path to the newly created file that did not exist before this method was invoked
   * @throws IllegalArgumentException if the prefix or suffix parameters cannot be used to generate a candidate file name
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws IOException if an I/O error occurs or the temporary-file directory does not exist
   */
  public static Path createTempFile(String prefix, String suffix, FileAttribute<?>... attrs);

  /**
   * Creates a new directory in the specified directory, using the given prefix to generate its name.
   * @param dir the path to directory in which to create the directory
   * @param prefix the prefix string to be used in generating the directory's name; may be `null`
   * @param attrs an optional list of file attributes to set atomically when creating the directory
   * @return the path to the newly created directory that did not exist before this method was invoked
   * @throws IllegalArgumentException if the prefix cannot be used to generate a candidate directory name
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws IOException if an I/O error occurs or `dir` does not exist
   */
  public static Path createTempDirectory(Path dir, String prefix, FileAttribute<?>... attrs);

  /**
   * Creates a new directory in the default temporary-file directory, using the given prefix to generate its name.
   * @param prefix the prefix string to be used in generating the directory's name; may be `null`
   * @param attrs an optional list of file attributes to set atomically when creating the directory
   * @return the path to the newly created directory that did not exist before this method was invoked
   * @throws IllegalArgumentException if the prefix cannot be used to generate a candidate directory name
   * @throws UnsupportedOperationException if the array contains an attribute that cannot be set atomically when creating the directory
   * @throws IOException if an I/O error occurs or the temporary-file directory does not exist
   */
  public static Path createTempDirectory(String prefix, FileAttribute<?>... attrs);

  /**
   * Creates a symbolic link to a target, failing if `link` locates an existing file (optional operation).
   * @param link the path of the symbolic link to create
   * @param target the target of the symbolic link
   * @param attrs the array of attributes to set atomically when creating the symbolic link
   * @return the path to the symbolic link
   * @throws UnsupportedOperationException if the implementation does not support symbolic links or the array contains an attribute that cannot be set atomically when creating the symbolic link
   * @throws FileAlreadyExistsException if `link` locates an existing file (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static Path createSymbolicLink(Path link, Path target, FileAttribute<?>... attrs);

  /**
   * Creates a new link (directory entry) for an existing file, failing if `link` locates an existing file (optional operation).
   * @param link the link (directory entry) to create
   * @param existing a path to an existing file
   * @return the path to the link (directory entry)
   * @throws UnsupportedOperationException if the implementation does not support adding an existing file to a directory
   * @throws FileAlreadyExistsException if `link` locates an existing file (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static Path createLink(Path link, Path existing);

  /**
   * Deletes a file.
   * @param path the path to the file to delete
   * @throws NoSuchFileException if the file does not exist (optional specific exception)
   * @throws DirectoryNotEmptyException if the file is a directory and could not otherwise be deleted because the directory is not empty (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static void delete(Path path);

  /**
   * Deletes a file if it exists.
   * @param path the path to the file to delete
   * @return `true` if the file was deleted by this method; `false` if the file could not be deleted because it did not exist
   * @throws DirectoryNotEmptyException if the file is a directory and could not otherwise be deleted because the directory is not empty (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static boolean deleteIfExists(Path path);

  /**
   * Copy a file to a target file.
   * @param source the path to the file to copy
   * @param target the path to the target file (may be associated with a different provider to the source path)
   * @param options options specifying how the copy should be done
   * @return the path to the target file
   * @throws UnsupportedOperationException if the array contains a copy option that is not supported
   * @throws FileAlreadyExistsException if the target file exists but cannot be replaced because the `REPLACE_EXISTING` option is not specified (optional specific exception)
   * @throws DirectoryNotEmptyException the `REPLACE_EXISTING` option is specified but the file cannot be replaced because it is a non-empty directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static Path copy(Path source, Path target, CopyOption... options);

  /**
   * Move or rename a file to a target file.
   * @param source the path to the file to move
   * @param target the path to the target file (may be associated with a different provider to the source path)
   * @param options options specifying how the move should be done
   * @return the path to the target file
   * @throws UnsupportedOperationException if the array contains a copy option that is not supported
   * @throws AtomicMoveNotSupportedException if the options array contains the `ATOMIC_MOVE` option but the file cannot be moved as an atomic file system operation.
   * @throws IOException if an I/O error occurs
   */
  public static Path move(Path source, Path target, CopyOption... options);

  /**
   * Reads the target of a symbolic link (optional operation).
   * @param link the path to the symbolic link
   * @return a `Path` object representing the target of the link
   * @throws UnsupportedOperationException if the implementation does not support symbolic links
   * @throws NotLinkException if the target could otherwise not be read because the file is not a symbolic link (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public static Path readSymbolicLink(Path link);

  /**
   * Returns the `FileStore` representing the file store where a file is located.
   * @param path the path to the file
   * @return the file store where the file is stored
   * @throws IOException if an I/O error occurs
   */
  public static FileStore getFileStore(Path path);

  /**
   * Tests if two paths locate the same file.
   * @param path one path to the file
   * @param path2 the other path
   * @return `true` if, and only if, the two paths locate the same file
   * @throws IOException if an I/O error occurs
   */
  public static boolean isSameFile(Path path, Path path2);

  /**
   * Finds and returns the position of the first mismatched byte in the content of two files, or `-1L` if there is no mismatch.
   * @param path the path to the first file
   * @param path2 the path to the second file
   * @return the position of the first mismatch or `-1L` if no mismatch
   * @throws IOException if an I/O error occurs
   */
  public static long mismatch(Path path, Path path2);

  /**
   * Tells whether or not a file is considered hidden.
   * @param path the path to the file to test
   * @return `true` if the file is considered hidden
   * @throws IOException if an I/O error occurs
   */
  public static boolean isHidden(Path path);

  /**
   * Probes the content type of a file.
   * @param path the path to the file to probe
   * @return The content type of the file, or `null` if the content type cannot be determined
   * @throws IOException if an I/O error occurs
   */
  public static String probeContentType(Path path);

  /**
   * Returns a file attribute view of a given type.
   * @param path the path to the file
   * @param type the `Class` object corresponding to the file attribute view
   * @param options options indicating how symbolic links are handled
   * @return a file attribute view of the specified type, or `null` if the attribute view type is not available
   */
  public static V getFileAttributeView(Path path, Class<V> type, LinkOption... options);

  /**
   * Reads a file's attributes as a bulk operation.
   * @param path the path to the file
   * @param type the `Class` of the file attributes required to read
   * @param options options indicating how symbolic links are handled
   * @return the file attributes
   * @throws UnsupportedOperationException if an attributes of the given type are not supported
   * @throws IOException if an I/O error occurs
   */
  public static A readAttributes(Path path, Class<A> type, LinkOption... options);

  /**
   * Sets the value of a file attribute.
   * @param path the path to the file
   * @param attribute the attribute to set
   * @param value the attribute value
   * @param options options indicating how symbolic links are handled
   * @return the given path
   * @throws UnsupportedOperationException if the attribute view is not available
   * @throws IllegalArgumentException if the attribute name is not specified, or is not recognized, or the attribute value is of the correct type but has an inappropriate value
   * @throws ClassCastException if the attribute value is not of the expected type or is a collection containing elements that are not of the expected type
   * @throws IOException if an I/O error occurs
   */
  public static Path setAttribute(Path path, String attribute, Object value, LinkOption... options);

  /**
   * Reads the value of a file attribute.
   * @param path the path to the file
   * @param attribute the attribute to read
   * @param options options indicating how symbolic links are handled
   * @return the attribute value
   * @throws UnsupportedOperationException if the attribute view is not available
   * @throws IllegalArgumentException if the attribute name is not specified or is not recognized
   * @throws IOException if an I/O error occurs
   */
  public static Object getAttribute(Path path, String attribute, LinkOption... options);

  /**
   * Reads a set of file attributes as a bulk operation.
   * @param path the path to the file
   * @param attributes the attributes to read
   * @param options options indicating how symbolic links are handled
   * @return a map of the attributes returned; The map's keys are the attribute names, its values are the attribute values
   * @throws UnsupportedOperationException if the attribute view is not available
   * @throws IllegalArgumentException if no attributes are specified or an unrecognized attribute is specified
   * @throws IOException if an I/O error occurs
   */
  public static Map<String, Object> readAttributes(Path path, String attributes, LinkOption... options);

  /**
   * Returns a file's POSIX file permissions.
   * @param path the path to the file
   * @param options options indicating how symbolic links are handled
   * @return the file permissions
   * @throws UnsupportedOperationException if the associated file system does not support the `PosixFileAttributeView`
   * @throws IOException if an I/O error occurs
   */
  public static Set<PosixFilePermission> getPosixFilePermissions(Path path, LinkOption... options);

  /**
   * Sets a file's POSIX permissions.
   * @param path The path to the file
   * @param perms The new set of permissions
   * @return The given path
   * @throws UnsupportedOperationException if the associated file system does not support the `PosixFileAttributeView`
   * @throws ClassCastException if the sets contains elements that are not of type `PosixFilePermission`
   * @throws IOException if an I/O error occurs
   */
  public static Path setPosixFilePermissions(Path path, Set<PosixFilePermission> perms);

  /**
   * Returns the owner of a file.
   * @param path The path to the file
   * @param options options indicating how symbolic links are handled
   * @return A user principal representing the owner of the file
   * @throws UnsupportedOperationException if the associated file system does not support the `FileOwnerAttributeView`
   * @throws IOException if an I/O error occurs
   */
  public static UserPrincipal getOwner(Path path, LinkOption... options);

  /**
   * Updates the file owner.
   * @param path The path to the file
   * @param owner The new file owner
   * @return The given path
   * @throws UnsupportedOperationException if the associated file system does not support the `FileOwnerAttributeView`
   * @throws IOException if an I/O error occurs
   */
  public static Path setOwner(Path path, UserPrincipal owner);

  /**
   * Tests whether a file is a symbolic link.
   * @param path The path to the file
   * @return `true` if the file is a symbolic link; `false` if the file does not exist, is not a symbolic link, or it cannot be determined if the file is a symbolic link or not.
   */
  public static boolean isSymbolicLink(Path path);

  /**
   * Tests whether a file is a directory.
   * @param path the path to the file to test
   * @param options options indicating how symbolic links are handled
   * @return `true` if the file is a directory; `false` if the file does not exist, is not a directory, or it cannot be determined if the file is a directory or not.
   */
  public static boolean isDirectory(Path path, LinkOption... options);

  /**
   * Tests whether a file is a regular file with opaque content.
   * @param path the path to the file
   * @param options options indicating how symbolic links are handled
   * @return `true` if the file is a regular file; `false` if the file does not exist, is not a regular file, or it cannot be determined if the file is a regular file or not.
   */
  public static boolean isRegularFile(Path path, LinkOption... options);

  /**
   * Returns a file's last modified time.
   * @param path the path to the file
   * @param options options indicating how symbolic links are handled
   * @return a `FileTime` representing the time the file was last modified, or an implementation specific default when a time stamp to indicate the time of last modification is not supported by the file system
   * @throws IOException if an I/O error occurs
   */
  public static FileTime getLastModifiedTime(Path path, LinkOption... options);

  /**
   * Updates a file's last modified time attribute.
   * @param path the path to the file
   * @param time the new last modified time
   * @return the given path
   * @throws IOException if an I/O error occurs
   */
  public static Path setLastModifiedTime(Path path, FileTime time);

  /**
   * Returns the size of a file (in bytes).
   * @param path the path to the file
   * @return the file size, in bytes
   * @throws IOException if an I/O error occurs
   */
  public static long size(Path path);

  /**
   * Tests whether a file exists.
   * @param path the path to the file to test
   * @param options options indicating how symbolic links are handled
   * @return `true` if the file exists; `false` if the file does not exist or its existence cannot be determined.
   */
  public static boolean exists(Path path, LinkOption... options);

  /**
   * Tests whether the file located by this path does not exist.
   * @param path the path to the file to test
   * @param options options indicating how symbolic links are handled
   * @return `true` if the file does not exist; `false` if the file exists or its existence cannot be determined
   */
  public static boolean notExists(Path path, LinkOption... options);

  /**
   * Tests whether a file is readable.
   * @param path the path to the file to check
   * @return `true` if the file exists and is readable; `false` if the file does not exist, read access would be denied because the Java virtual machine has insufficient privileges, or access cannot be determined
   */
  public static boolean isReadable(Path path);

  /**
   * Tests whether a file is writable.
   * @param path the path to the file to check
   * @return `true` if the file exists and is writable; `false` if the file does not exist, write access would be denied because the Java virtual machine has insufficient privileges, or access cannot be determined
   */
  public static boolean isWritable(Path path);

  /**
   * Tests whether a file is executable.
   * @param path the path to the file to check
   * @return `true` if the file exists and is executable; `false` if the file does not exist, execute access would be denied because the Java virtual machine has insufficient privileges, or access cannot be determined
   */
  public static boolean isExecutable(Path path);

  /**
   * Walks a file tree.
   * @param start the starting file
   * @param options options to configure the traversal
   * @param maxDepth the maximum number of directory levels to visit
   * @param visitor the file visitor to invoke for each file
   * @return the starting file
   * @throws IllegalArgumentException if the `maxDepth` parameter is negative
   * @throws IOException if an I/O error is thrown by a visitor method
   */
  public static Path walkFileTree(Path start, Set<FileVisitOption> options, int maxDepth, FileVisitor<? super Path> visitor);

  /**
   * Walks a file tree.
   * @param start the starting file
   * @param visitor the file visitor to invoke for each file
   * @return the starting file
   * @throws IOException if an I/O error is thrown by a visitor method
   */
  public static Path walkFileTree(Path start, FileVisitor<? super Path> visitor);

  /**
   * Opens a file for reading, returning a `BufferedReader` that may be used to read text from the file in an efficient manner.
   * @param path the path to the file
   * @param cs the charset to use for decoding
   * @return a new buffered reader, with default buffer size, to read text from the file
   * @throws IOException if an I/O error occurs opening the file
   */
  public static BufferedReader newBufferedReader(Path path, Charset cs);

  /**
   * Opens a file for reading, returning a `BufferedReader` to read text from the file in an efficient manner.
   * @param path the path to the file
   * @return a new buffered reader, with default buffer size, to read text from the file
   * @throws IOException if an I/O error occurs opening the file
   */
  public static BufferedReader newBufferedReader(Path path);

  /**
   * Opens or creates a file for writing, returning a `BufferedWriter` that may be used to write text to the file in an efficient manner.
   * @param path the path to the file
   * @param cs the charset to use for encoding
   * @param options options specifying how the file is opened
   * @return a new buffered writer, with default buffer size, to write text to the file
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs opening or creating the file
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified (optional specific exception)
   */
  public static BufferedWriter newBufferedWriter(Path path, Charset cs, OpenOption... options);

  /**
   * Opens or creates a file for writing, returning a `BufferedWriter` to write text to the file in an efficient manner.
   * @param path the path to the file
   * @param options options specifying how the file is opened
   * @return a new buffered writer, with default buffer size, to write text to the file
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs opening or creating the file
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified (optional specific exception)
   */
  public static BufferedWriter newBufferedWriter(Path path, OpenOption... options);

  /**
   * Copies all bytes from an input stream to a file.
   * @param in the input stream to read from
   * @param target the path to the file
   * @param options options specifying how the copy should be done
   * @return the number of bytes read or written
   * @throws IOException if an I/O error occurs when reading or writing
   * @throws FileAlreadyExistsException if the target file exists but cannot be replaced because the `REPLACE_EXISTING` option is not specified (optional specific exception)
   * @throws DirectoryNotEmptyException the `REPLACE_EXISTING` option is specified but the file cannot be replaced because it is a non-empty directory (optional specific exception)
   * @throws UnsupportedOperationException if `options` contains a copy option that is not supported
   */
  public static long copy(InputStream in, Path target, CopyOption... options);

  /**
   * Copies all bytes from a file to an output stream.
   * @param source the path to the file
   * @param out the output stream to write to
   * @return the number of bytes read or written
   * @throws IOException if an I/O error occurs when reading or writing
   */
  public static long copy(Path source, OutputStream out);

  /**
   * Reads all the bytes from a file.
   * @param path the path to the file
   * @return a byte array containing the bytes read from the file
   * @throws IOException if an I/O error occurs reading from the stream
   * @throws OutOfMemoryError if an array of the required size cannot be allocated, for example the file is larger that `2GB`
   */
  public static byte[] readAllBytes(Path path);

  /**
   * Reads all content from a file into a string, decoding from bytes to characters using the `UTF-8` `charset`.
   * @param path the path to the file
   * @return a String containing the content read from the file
   * @throws IOException if an I/O error occurs reading from the file or a malformed or unmappable byte sequence is read
   * @throws OutOfMemoryError if the file is extremely large, for example larger than `2GB`
   */
  public static String readString(Path path);

  /**
   * Reads all characters from a file into a string, decoding from bytes to characters using the specified `charset`.
   * @param path the path to the file
   * @param cs the charset to use for decoding
   * @return a String containing the content read from the file
   * @throws IOException if an I/O error occurs reading from the file or a malformed or unmappable byte sequence is read
   * @throws OutOfMemoryError if the file is extremely large, for example larger than `2GB`
   */
  public static String readString(Path path, Charset cs);

  /**
   * Read all lines from a file.
   * @param path the path to the file
   * @param cs the charset to use for decoding
   * @return the lines from the file as a `List`; whether the `List` is modifiable or not is implementation dependent and therefore not specified
   * @throws IOException if an I/O error occurs reading from the file or a malformed or unmappable byte sequence is read
   */
  public static List<String> readAllLines(Path path, Charset cs);

  /**
   * Read all lines from a file.
   * @param path the path to the file
   * @return the lines from the file as a `List`; whether the `List` is modifiable or not is implementation dependent and therefore not specified
   * @throws IOException if an I/O error occurs reading from the file or a malformed or unmappable byte sequence is read
   */
  public static List<String> readAllLines(Path path);

  /**
   * Writes bytes to a file.
   * @param path the path to the file
   * @param bytes the byte array with the bytes to write
   * @param options options specifying how the file is opened
   * @return the path
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs writing to or creating the file
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified (optional specific exception)
   */
  public static Path write(Path path, byte[] bytes, OpenOption... options);

  /**
   * Write lines of text to a file.
   * @param path the path to the file
   * @param lines an object to iterate over the char sequences
   * @param cs the charset to use for encoding
   * @param options options specifying how the file is opened
   * @return the path
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs writing to or creating the file, or the text cannot be encoded using the specified charset
   * @throws UnsupportedOperationException if an unsupported option is specified
   * @throws FileAlreadyExistsException If the path locates an existing file and the `CREATE_NEW` option is specified (optional specific exception)
   */
  public static Path write(Path path, Iterable<? extends CharSequence> lines, Charset cs, OpenOption... options);

  /**
   * Write lines of text to a file.
   * @param path the path to the file
   * @param lines an object to iterate over the char sequences
   * @param options options specifying how the file is opened
   * @return the path
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs writing to or creating the file, or the text cannot be encoded as `UTF-8`
   * @throws UnsupportedOperationException if an unsupported option is specified
   */
  public static Path write(Path path, Iterable<? extends CharSequence> lines, OpenOption... options);

  /**
   * Write a `CharSequence` to a file.
   * @param path the path to the file
   * @param csq the CharSequence to be written
   * @param options options specifying how the file is opened
   * @return the path
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs writing to or creating the file, or the text cannot be encoded using UTF-8
   * @throws UnsupportedOperationException if an unsupported option is specified
   */
  public static Path writeString(Path path, CharSequence csq, OpenOption... options);

  /**
   * Write a `CharSequence` to a file.
   * @param path the path to the file
   * @param csq the CharSequence to be written
   * @param cs the charset to use for encoding
   * @param options options specifying how the file is opened
   * @return the path
   * @throws IllegalArgumentException if `options` contains an invalid combination of options
   * @throws IOException if an I/O error occurs writing to or creating the file, or the text cannot be encoded using the specified charset
   * @throws UnsupportedOperationException if an unsupported option is specified
   */
  public static Path writeString(Path path, CharSequence csq, Charset cs, OpenOption... options);

  /**
   * Returns a lazily populated `Stream`, the elements of which are the entries in the directory.
   * @param dir The path to the directory
   * @return The `Stream` describing the content of the directory
   * @throws NotDirectoryException if the file could not otherwise be opened because it is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs when opening the directory
   */
  public static Stream<Path> list(Path dir);

  /**
   * Returns a `Stream` that is lazily populated with `Path` by walking the file tree rooted at a given starting file.
   * @param start the starting file
   * @param maxDepth the maximum number of directory levels to visit
   * @param options options to configure the traversal
   * @return the `Stream` of `Path`
   * @throws IllegalArgumentException if the `maxDepth` parameter is negative
   * @throws IOException if an I/O error is thrown when accessing the starting file.
   */
  public static Stream<Path> walk(Path start, int maxDepth, FileVisitOption... options);

  /**
   * Returns a `Stream` that is lazily populated with `Path` by walking the file tree rooted at a given starting file.
   * @param start the starting file
   * @param options options to configure the traversal
   * @return the `Stream` of `Path`
   * @throws IOException if an I/O error is thrown when accessing the starting file.
   */
  public static Stream<Path> walk(Path start, FileVisitOption... options);

  /**
   * Returns a `Stream` that is lazily populated with `Path` by searching for files in a file tree rooted at a given starting file.
   * @param start the starting file
   * @param maxDepth the maximum number of directory levels to search
   * @param matcher the function used to decide whether a file should be included in the returned stream
   * @param options options to configure the traversal
   * @return the `Stream` of `Path`
   * @throws IllegalArgumentException if the `maxDepth` parameter is negative
   * @throws IOException if an I/O error is thrown when accessing the starting file.
   */
  public static Stream<Path> find(Path start, int maxDepth, BiPredicate<Path, BasicFileAttributes> matcher, FileVisitOption... options);

  /**
   * Read all lines from a file as a `Stream`.
   * @param path the path to the file
   * @param cs the charset to use for decoding
   * @return the lines from the file as a `Stream`
   * @throws IOException if an I/O error occurs opening the file
   */
  public static Stream<String> lines(Path path, Charset cs);

  /**
   * Read all lines from a file as a `Stream`.
   * @param path the path to the file
   * @return the lines from the file as a `Stream`
   * @throws IOException if an I/O error occurs opening the file
   */
  public static Stream<String> lines(Path path);
}
