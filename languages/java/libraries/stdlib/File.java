import java.io.File;

/**
 * An abstract representation of file and directory pathnames.
 */
public class File extends Serializable, Comparable {

  /**
   * The system-dependent default name-separator character.
   */
  public static final char separatorChar;

  /**
   * The system-dependent default name-separator character, represented as a string for convenience.
   */
  public static final String separator;

  /**
   * The system-dependent path-separator character.
   */
  public static final char pathSeparatorChar;

  /**
   * The system-dependent path-separator character, represented as a string for convenience.
   */
  public static final String pathSeparator;

  /**
   * Creates a new `File` instance by converting the given pathname string into an abstract pathname.
   * @param pathname A pathname string
   * @throws NullPointerException If the `pathname` argument is `null`
   */
  public File(String pathname);

  /**
   * Creates a new `File` instance from a parent pathname string and a child pathname string.
   * @param parent The parent pathname string
   * @param child The child pathname string
   * @throws NullPointerException If `child` is `null`
   */
  public File(String parent, String child);

  /**
   * Creates a new `File` instance from a parent abstract pathname and a child pathname string.
   * @param parent The parent abstract pathname
   * @param child The child pathname string
   * @throws NullPointerException If `child` is `null`
   */
  public File(File parent, String child);

  /**
   * Creates a new `File` instance by converting the given `file:` URI into an abstract pathname.
   * @param uri An absolute, hierarchical URI with a scheme equal to `"file"`, a non-empty path component, and undefined authority, query, and fragment components
   * @throws NullPointerException If `uri` is `null`
   * @throws IllegalArgumentException If the preconditions on the parameter do not hold
   */
  public File(URI uri);

  /**
   * Returns the name component of this abstract pathname.
   * @return The name component of this abstract pathname, or the empty string if this pathname's name sequence is empty
   */
  public String getName();

  /**
   * Returns the pathname string of this abstract pathname's parent, or `null` if this pathname does not name a parent directory.
   * @return The pathname string of the parent directory named by this abstract pathname, or `null` if this pathname does not name a parent
   */
  public String getParent();

  /**
   * Returns the abstract pathname of this abstract pathname's parent, or `null` if this pathname does not name a parent directory.
   * @return The abstract pathname of the parent directory named by this abstract pathname, or `null` if this pathname does not name a parent
   */
  public File getParentFile();

  /**
   * Converts this abstract pathname into a pathname string.
   * @return The string form of this abstract pathname
   */
  public String getPath();

  /**
   * Tests whether this abstract pathname is absolute.
   * @return `true` if this abstract pathname is absolute, `false` otherwise
   */
  public boolean isAbsolute();

  /**
   * Returns the absolute pathname string of this abstract pathname.
   * @return The absolute pathname string denoting the same file or directory as this abstract pathname
   */
  public String getAbsolutePath();

  /**
   * Returns the absolute form of this abstract pathname.
   * @return The absolute abstract pathname denoting the same file or directory as this abstract pathname
   */
  public File getAbsoluteFile();

  /**
   * Returns the canonical pathname string of this abstract pathname.
   * @return The canonical pathname string locating the same file or directory as this abstract pathname
   * @throws IOException If an I/O error occurs, which is possible because the construction of the canonical pathname may require filesystem queries
   */
  public String getCanonicalPath();

  /**
   * Returns the canonical form of this abstract pathname.
   * @return The canonical pathname string locating the same file or directory as this abstract pathname
   * @throws IOException If an I/O error occurs, which is possible because the construction of the canonical pathname may require filesystem queries
   */
  public File getCanonicalFile();

  /**
   * Converts this abstract pathname into a `file:` URL.
   * @return A URL object representing the equivalent file URL
   * @throws MalformedURLException If the path cannot be parsed as a URL
   */
  public URL toURL();

  /**
   * Constructs a `file:` URI that represents this abstract pathname.
   * @return An absolute, hierarchical URI with a scheme equal to `"file"`, a path representing this abstract pathname, and undefined authority, query, and fragment components
   */
  public URI toURI();

  /**
   * Tests whether the application can read the file located by this abstract pathname.
   * @return `true` if and only if the file located by this abstract pathname exists and can be read by the application; `false` otherwise
   */
  public boolean canRead();

  /**
   * Tests whether the application can modify the file located by this abstract pathname.
   * @return `true` if and only if the file system actually contains a file located by this abstract pathname and the application is allowed to write to the file; `false` otherwise.
   */
  public boolean canWrite();

  /**
   * Tests whether the file or directory located by this abstract pathname exists.
   * @return `true` if and only if the file or directory located by this abstract pathname exists; `false` otherwise
   */
  public boolean exists();

  /**
   * Tests whether the file located by this abstract pathname is a directory.
   * @return `true` if and only if the file located by this abstract pathname exists and is a directory; `false` otherwise
   */
  public boolean isDirectory();

  /**
   * Tests whether the file located by this abstract pathname is a normal file.
   * @return `true` if and only if the file located by this abstract pathname exists and is a normal file; `false` otherwise
   */
  public boolean isFile();

  /**
   * Tests whether the file located by this abstract pathname is a hidden file.
   * @return `true` if and only if the file located by this abstract pathname is hidden according to the conventions of the underlying platform
   */
  public boolean isHidden();

  /**
   * Returns the time that the file located by this abstract pathname was last modified.
   */
  public long lastModified();

  /**
   * Returns the length of the file located by this abstract pathname.
   * @return The length, in bytes, of the file located by this abstract pathname, or `0L` if the file does not exist. Some operating systems may return `0L` for pathnames locating system-dependent entities such as devices or pipes.
   */
  public long length();

  /**
   * Atomically creates a new, empty file named by this abstract pathname if and only if a file with this name does not yet exist.
   * @return `true` if the named file does not exist and was successfully created; `false` if the named file already exists, including if it is a symbolic link
   * @throws IOException If an I/O error occurred
   */
  public boolean createNewFile();

  /**
   * Deletes the file or directory located by this abstract pathname.
   * @return `true` if and only if the file or directory is successfully deleted; `false` otherwise
   */
  public boolean delete();

  /**
   * Requests that the file or directory located by this abstract pathname be deleted when the virtual machine terminates.
   */
  public void deleteOnExit();

  /**
   * Returns an array of strings naming the files and directories in the directory located by this abstract pathname.
   */
  public String[] list();

  /**
   * Returns an array of strings naming the files and directories in the directory located by this abstract pathname that satisfy the specified filter.
   * @param filter A filename filter
   */
  public String[] list(FilenameFilter filter);

  /**
   * Returns an array of abstract pathnames locating the files in the directory located by this abstract pathname.
   */
  public File[] listFiles();

  /**
   * Returns an array of abstract pathnames locating the files and directories in the directory located by this abstract pathname that satisfy the specified filter.
   * @param filter A filename filter
   */
  public File[] listFiles(FilenameFilter filter);

  /**
   * Returns an array of abstract pathnames locating the files and directories in the directory located by this abstract pathname that satisfy the specified filter.
   * @param filter A file filter
   */
  public File[] listFiles(FileFilter filter);

  /**
   * Creates the directory named by this abstract pathname.
   * @return `true` if and only if the directory was created; `false` otherwise
   */
  public boolean mkdir();

  /**
   * Creates the directory named by this abstract pathname, including any necessary but nonexistent parent directories.
   * @return `true` if and only if the directory was created, along with all necessary parent directories; `false` otherwise
   */
  public boolean mkdirs();

  /**
   * Renames the file located by this abstract pathname.
   * @param dest The new abstract pathname for the named file
   * @return `true` if and only if the renaming succeeded; `false` otherwise
   * @throws NullPointerException If parameter `dest` is `null`
   */
  public boolean renameTo(File dest);

  /**
   * Sets the last-modified time of the file or directory located by this abstract pathname.
   * @param time The new last-modified time, measured in milliseconds since the epoch (00:00:00 GMT, January 1, 1970)
   * @return `true` if and only if the operation succeeded; `false` otherwise
   * @throws IllegalArgumentException If the argument is negative
   */
  public boolean setLastModified(long time);

  /**
   * Marks the file or directory located by this abstract pathname so that only read operations are allowed.
   * @return `true` if and only if the operation succeeded; `false` otherwise
   */
  public boolean setReadOnly();

  /**
   * Sets the owner's or everybody's write permission of the file or directory located by this abstract pathname.
   * @param writable If `true`, sets the access permission to allow write operations; if `false` to disallow write operations
   * @return `true` if and only if the operation succeeded. The operation will fail if the user does not have permission to change the access permissions of this abstract pathname.
   */
  public boolean setWritable(boolean writable, boolean ownerOnly);

  /**
   * A convenience method to set the owner's write permission for the file or directory located by this abstract pathname.
   * @param writable If `true`, sets the access permission to allow write operations; if `false` to disallow write operations
   * @return `true` if and only if the operation succeeded. The operation will fail if the user does not have permission to change the access permissions of this abstract pathname.
   */
  public boolean setWritable(boolean writable);

  /**
   * Sets the owner's or everybody's read permission for the file or directory located by this abstract pathname.
   * @param readable If `true`, sets the access permission to allow read operations; if `false` to disallow read operations
   * @return `true` if the operation succeeds, `false` if it fails, or the value of the `readable` parameter if setting the read permission is not supported.
   */
  public boolean setReadable(boolean readable, boolean ownerOnly);

  /**
   * A convenience method to set the owner's read permission for the file or directory located by this abstract pathname.
   * @param readable If `true`, sets the access permission to allow read operations; if `false` to disallow read operations
   * @return `true` if the operation succeeds, `false` if it fails, or the value of the `readable` parameter if setting the read permission is not supported.
   */
  public boolean setReadable(boolean readable);

  /**
   * Sets the owner's or everybody's execute permission for the file or directory located by this abstract pathname.
   * @param executable If `true`, sets the access permission to allow execute operations; if `false` to disallow execute operations
   * @return `true` if the operation succeeds, `false` if it fails, or the value of the `executable` parameter if setting the execute permission is not supported.
   */
  public boolean setExecutable(boolean executable, boolean ownerOnly);

  /**
   * A convenience method to set the owner's execute permission for the file or directory located by this abstract pathname.
   * @param executable If `true`, sets the access permission to allow execute operations; if `false` to disallow execute operations
   * @return `true` if the operation succeeds, `false` if it fails, or the value of the `executable` parameter if setting the execute permission is not supported.
   */
  public boolean setExecutable(boolean executable);

  /**
   * Tests whether the application can execute the file located by this abstract pathname.
   * @return `true` if and only if the abstract pathname exists and the application is allowed to execute the file
   */
  public boolean canExecute();

  /**
   * List the available filesystem roots.
   * @return An array of `File` objects denoting the available filesystem roots, or `null` if the set of roots could not be determined. The array will be empty if there are no filesystem roots.
   */
  public static File[] listRoots();

  /**
   * Returns the size of the partition named by this abstract pathname.
   * @return The size, in bytes, of the partition or `0L` if this abstract pathname does not name a partition or if the size cannot be obtained
   */
  public long getTotalSpace();

  /**
   * Returns the number of unallocated bytes in the partition named by this abstract path name.
   * @return The number of unallocated bytes on the partition or `0L` if the abstract pathname does not name a partition or if this number cannot be obtained. This value will be less than or equal to the total file system size returned by `#getTotalSpace`.
   */
  public long getFreeSpace();

  /**
   * Returns the number of bytes available to this virtual machine on the partition named by this abstract pathname.
   */
  public long getUsableSpace();

  /**
   * Creates a new empty file in the specified directory, using the given prefix and suffix strings to generate its name.
   * @param prefix The prefix string to be used in generating the file's name; must be at least three characters long
   * @param suffix The suffix string to be used in generating the file's name; may be `null`, in which case the suffix `".tmp"` will be used
   * @param directory The directory in which the file is to be created, or `null` if the default temporary-file directory is to be used
   * @return An abstract pathname locating a newly-created empty file
   * @throws IllegalArgumentException If the `prefix` argument contains fewer than three characters
   * @throws IOException If a file could not be created
   */
  public static File createTempFile(String prefix, String suffix, File directory);

  /**
   * Creates an empty file in the default temporary-file directory, using the given prefix and suffix to generate its name.
   * @param prefix The prefix string to be used in generating the file's name; must be at least three characters long
   * @param suffix The suffix string to be used in generating the file's name; may be `null`, in which case the suffix `".tmp"` will be used
   * @return An abstract pathname locating a newly-created empty file
   * @throws IllegalArgumentException If the `prefix` argument contains fewer than three characters
   * @throws IOException If a file could not be created
   */
  public static File createTempFile(String prefix, String suffix);

  /**
   * Compares two abstract pathnames lexicographically.
   * @param pathname The abstract pathname to be compared to this abstract pathname
   */
  public int compareTo(File pathname);

  /**
   * Tests this abstract pathname for equality with the given object.
   * @param obj The object to be compared with this abstract pathname
   * @return `true` if and only if the objects are the same; `false` otherwise
   */
  public boolean equals(Object obj);

  /**
   * Computes a hash code for this abstract pathname.
   * @return A hash code for this abstract pathname
   */
  public int hashCode();

  /**
   * Returns the pathname string of this abstract pathname.
   * @return The string form of this abstract pathname
   */
  public String toString();

  /**
   * Returns a `java.nio.file.Path` object constructed from this abstract path.
   * @return a `Path` constructed from this abstract path
   * @throws java.nio.file.InvalidPathException if a `Path` object cannot be constructed from the abstract path (see `FileSystem.getPath`)
   */
  public Path toPath();
}
