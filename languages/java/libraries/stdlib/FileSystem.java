import java.nio.file.FileSystem;

/**
 * Provides an interface to a file system and is the factory for objects to access files and other objects in the file system.
 */
public class FileSystem extends Closeable {

  /**
   * Returns the provider that created this file system.
   * @return The provider that created this file system.
   */
  public FileSystemProvider provider();

  /**
   * Closes this file system.
   * @throws IOException If an I/O error occurs
   * @throws UnsupportedOperationException Thrown in the case of the default file system
   */
  public void close();

  /**
   * Tells whether or not this file system is open.
   * @return `true` if, and only if, this file system is open
   */
  public boolean isOpen();

  /**
   * Tells whether or not this file system allows only read-only access to its file stores.
   * @return `true` if, and only if, this file system provides read-only access
   */
  public boolean isReadOnly();

  /**
   * Returns the name separator, represented as a string.
   * @return The name separator
   */
  public String getSeparator();

  /**
   * Returns an object to iterate over the paths of the root directories.
   * @return An object to iterate over the root directories
   */
  public Iterable<Path> getRootDirectories();

  /**
   * Returns an object to iterate over the underlying file stores.
   * @return An object to iterate over the backing file stores
   */
  public Iterable<FileStore> getFileStores();

  /**
   * Returns the set of the `names` of the file attribute views supported by this `FileSystem`.
   * @return An unmodifiable set of the names of the supported file attribute views
   */
  public Set<String> supportedFileAttributeViews();

  /**
   * Converts a path string, or a sequence of strings that when joined form a path string, to a `Path`.
   * @param first the path string or initial part of the path string
   * @param more additional strings to be joined to form the path string
   * @return the resulting `Path`
   * @throws InvalidPathException If the path string cannot be converted
   */
  public Path getPath(String first, String... more);

  /**
   * Returns a `PathMatcher` that performs match operations on the `String` representation of `Path` objects by interpreting a given pattern.
   * @param syntaxAndPattern The syntax and pattern
   * @return A path matcher that may be used to match paths against the pattern
   * @throws IllegalArgumentException If the parameter does not take the form: `syntax:pattern`
   * @throws java.util.regex.PatternSyntaxException If the pattern is invalid
   * @throws UnsupportedOperationException If the pattern syntax is not known to the implementation
   */
  public PathMatcher getPathMatcher(String syntaxAndPattern);

  /**
   * Returns the `UserPrincipalLookupService` for this file system (optional operation).
   * @throws UnsupportedOperationException If this `FileSystem` does not does have a lookup service
   * @return The `UserPrincipalLookupService` for this file system
   */
  public UserPrincipalLookupService getUserPrincipalLookupService();

  /**
   * Constructs a new `WatchService` (optional operation).
   * @return a new watch service
   * @throws UnsupportedOperationException If this `FileSystem` does not support watching file system objects for changes and events. This exception is not thrown by `FileSystems` created by the default provider.
   * @throws IOException If an I/O error occurs
   */
  public WatchService newWatchService();
}
