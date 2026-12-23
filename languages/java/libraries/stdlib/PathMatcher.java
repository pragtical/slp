import java.nio.file.PathMatcher;

/**
 * An interface that is implemented by objects that perform match operations on paths.
 */
public interface PathMatcher {

  /**
   * Tells if given path matches this matcher's pattern.
   * @param path the path to match
   * @return `true` if, and only if, the path matches this matcher's pattern
   */
  public boolean matches(Path path);
}
