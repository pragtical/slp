import java.nio.file.Path;

/**
 * An object that may be used to locate a file in a file system.
 */
public interface Path extends Comparable, Iterable, Watchable {

  /**
   * Returns a `Path` by converting a path string, or a sequence of strings that when joined form a path string.
   * @param first the path string or initial part of the path string
   * @param more additional strings to be joined to form the path string
   * @return the resulting `Path`
   * @throws InvalidPathException if the path string cannot be converted to a `Path`
   */
  public static Path of(String first, String... more);

  /**
   * Returns a `Path` by converting a URI.
   * @param uri the URI to convert
   * @return the resulting `Path`
   * @throws IllegalArgumentException if preconditions on the `uri` parameter do not hold. The format of the URI is provider specific.
   * @throws FileSystemNotFoundException The file system, identified by the URI, does not exist and cannot be created automatically, or the provider identified by the URI's scheme component is not installed
   */
  public static Path of(URI uri);

  /**
   * Returns the file system that created this object.
   * @return the file system that created this object
   */
  public FileSystem getFileSystem();

  /**
   * Tells whether or not this path is absolute.
   * @return `true` if, and only if, this path is absolute
   */
  public boolean isAbsolute();

  /**
   * Returns the root component of this path as a `Path` object, or `null` if this path does not have a root component.
   * @return a path representing the root component of this path, or `null`
   */
  public Path getRoot();

  /**
   * Returns the name of the file or directory denoted by this path as a `Path` object.
   * @return a path representing the name of the file or directory, or `null` if this path has zero elements
   */
  public Path getFileName();

  /**
   * Returns the parent path, or `null` if this path does not have a parent.
   * @return a path representing the path's parent
   */
  public Path getParent();

  /**
   * Returns the number of name elements in the path.
   * @return the number of elements in the path, or `0` if this path only represents a root component
   */
  public int getNameCount();

  /**
   * Returns a name element of this path as a `Path` object.
   * @param index the index of the element
   * @return the name element
   * @throws IllegalArgumentException if `index` is negative, `index` is greater than or equal to the number of elements, or this path has zero name elements
   */
  public Path getName(int index);

  /**
   * Returns a relative `Path` that is a subsequence of the name elements of this path.
   * @param beginIndex the index of the first element, inclusive
   * @param endIndex the index of the last element, exclusive
   * @return a new `Path` object that is a subsequence of the name elements in this `Path`
   * @throws IllegalArgumentException if `beginIndex` is negative, or greater than or equal to the number of elements. If `endIndex` is less than or equal to `beginIndex`, or larger than the number of elements.
   */
  public Path subpath(int beginIndex, int endIndex);

  /**
   * Tests if this path starts with the given path.
   * @param other the given path
   * @return `true` if this path starts with the given path; otherwise `false`
   */
  public boolean startsWith(Path other);

  /**
   * Tests if this path starts with a `Path`, constructed by converting the given path string, in exactly the manner specified by the `startsWith(Path)` method.
   * @param other the given path string
   * @return `true` if this path starts with the given path; otherwise `false`
   * @throws InvalidPathException If the path string cannot be converted to a Path.
   */
  public boolean startsWith(String other);

  /**
   * Tests if this path ends with the given path.
   * @param other the given path
   * @return `true` if this path ends with the given path; otherwise `false`
   */
  public boolean endsWith(Path other);

  /**
   * Tests if this path ends with a `Path`, constructed by converting the given path string, in exactly the manner specified by the `endsWith(Path)` method.
   * @param other the given path string
   * @return `true` if this path ends with the given path; otherwise `false`
   * @throws InvalidPathException If the path string cannot be converted to a Path.
   */
  public boolean endsWith(String other);

  /**
   * Returns a path that is this path with redundant name elements eliminated.
   * @return the resulting path or this path if it does not contain redundant name elements; an empty path is returned if this path does not have a root component and all name elements are redundant
   */
  public Path normalize();

  /**
   * Resolve the given path against this path.
   * @param other the path to resolve against this path
   * @return the resulting path
   */
  public Path resolve(Path other);

  /**
   * Converts a given path string to a `Path` and resolves it against this `Path` in exactly the manner specified by the `resolve` method.
   * @param other the path string to resolve against this path
   * @return the resulting path
   * @throws InvalidPathException if the path string cannot be converted to a Path.
   */
  public Path resolve(String other);

  /**
   * Resolves a path against this path, and then iteratively resolves any additional paths.
   * @param first the first path to resolve against this path
   * @param more additional paths to iteratively resolve
   * @return the resulting path
   */
  public Path resolve(Path first, Path... more);

  /**
   * Converts a path string to a path, resolves that path against this path, and then iteratively performs the same procedure for any additional path strings.
   * @param first the first path string to convert to a path and resolve against this path
   * @param more additional path strings to be iteratively converted to paths and resolved
   * @return the resulting path
   * @throws InvalidPathException if a path string cannot be converted to a Path.
   */
  public Path resolve(String first, String... more);

  /**
   * Resolves the given path against this path's `parent` path.
   * @param other the path to resolve against this path's parent
   * @return the resulting path
   */
  public Path resolveSibling(Path other);

  /**
   * Converts a given path string to a `Path` and resolves it against this path's `parent` path in exactly the manner specified by the `resolveSibling` method.
   * @param other the path string to resolve against this path's parent
   * @return the resulting path
   * @throws InvalidPathException if the path string cannot be converted to a Path.
   */
  public Path resolveSibling(String other);

  /**
   * Constructs a relative path between this path and a given path.
   * @param other the path to relativize against this path
   * @return the resulting relative path, or an empty path if both paths are equal
   * @throws IllegalArgumentException if `other` is not a `Path` that can be relativized against this path
   */
  public Path relativize(Path other);

  /**
   * Returns a URI to represent this path.
   * @return the URI representing this path
   * @throws java.io.IOError if an I/O error occurs obtaining the absolute path, or where a file system is constructed to access the contents of a file as a file system, and the URI of the enclosing file system cannot be obtained
   */
  public URI toUri();

  /**
   * Returns a `Path` object representing the absolute path of this path.
   * @return a `Path` object representing the absolute path
   * @throws java.io.IOError if an I/O error occurs
   */
  public Path toAbsolutePath();

  /**
   * Returns the real path of an existing file.
   * @param options options indicating how symbolic links are handled
   * @return an absolute path represent the real path of the file located by this object
   * @throws IOException if the file does not exist or an I/O error occurs
   */
  public Path toRealPath(LinkOption... options);

  /**
   * Returns a `File` object representing this path.
   * @return a `File` object representing this path
   * @throws UnsupportedOperationException if this `Path` is not associated with the default provider
   */
  public File toFile();

  /**
   * Registers the file located by this path with a watch service.
   * @param watcher the watch service to which this object is to be registered
   * @param events the events for which this object should be registered
   * @param modifiers the modifiers, if any, that modify how the object is registered
   * @return a key representing the registration of this object with the given watch service
   * @throws UnsupportedOperationException if unsupported events or modifiers are specified
   * @throws IllegalArgumentException if an invalid combination of events or modifiers is specified
   * @throws ClosedWatchServiceException if the watch service is closed
   * @throws NotDirectoryException if the file is registered to watch the entries in a directory and the file is not a directory (optional specific exception)
   * @throws IOException if an I/O error occurs
   */
  public WatchKey register(WatchService watcher, WatchEvent.Kind<?>[] events, WatchEvent.Modifier... modifiers);

  /**
   * Registers the file located by this path with a watch service.
   * @param watcher The watch service to which this object is to be registered
   * @param events The events for which this object should be registered
   * @return A key representing the registration of this object with the given watch service
   * @throws UnsupportedOperationException If unsupported events are specified
   * @throws IllegalArgumentException If an invalid combination of events is specified
   * @throws ClosedWatchServiceException If the watch service is closed
   * @throws NotDirectoryException If the file is registered to watch the entries in a directory and the file is not a directory (optional specific exception)
   * @throws IOException If an I/O error occurs
   */
  public WatchKey register(WatchService watcher, WatchEvent.Kind<?>... events);

  /**
   * Returns an iterator over the name elements of this path.
   * @return an iterator over the name elements of this path
   */
  public Iterator<Path> iterator();

  /**
   * Compares two abstract paths lexicographically.
   * @param other the path compared to this path.
   * @return zero if the argument is `equal` to this path, a value less than zero if this path is lexicographically less than the argument, or a value greater than zero if this path is lexicographically greater than the argument
   * @throws ClassCastException if the paths are associated with different providers
   */
  public int compareTo(Path other);

  /**
   * Tests this path for equality with the given object.
   * @param other the object to which this object is to be compared
   * @return `true` if, and only if, the given object is a `Path` that is identical to this `Path`
   */
  public boolean equals(Object other);

  /**
   * Computes a hash code for this path.
   * @return the hash-code value for this path
   */
  public int hashCode();

  /**
   * Returns the string representation of this path.
   */
  public String toString();
}
