import java.nio.file.Paths;

/**
 * This class consists exclusively of static methods that return a `Path` by converting a path string or `URI`.
 */
public class Paths {

  /**
   * Converts a path string, or a sequence of strings that when joined form a path string, to a `Path`.
   * @param first the path string or initial part of the path string
   * @param more additional strings to be joined to form the path string
   * @return the resulting `Path`
   * @throws InvalidPathException if the path string cannot be converted to a `Path`
   */
  public static Path get(String first, String... more);

  /**
   * Converts the given URI to a `Path` object.
   * @param uri the URI to convert
   * @return the resulting `Path`
   * @throws IllegalArgumentException if preconditions on the `uri` parameter do not hold. The format of the URI is provider specific.
   * @throws FileSystemNotFoundException The file system, identified by the URI, does not exist and cannot be created automatically, or the provider identified by the URI's scheme component is not installed
   */
  public static Path get(URI uri);
}
