import java.io.FileFilter;

/**
 * A filter for abstract pathnames.
 */
public interface FileFilter {

  /**
   * Tests whether or not the specified abstract pathname should be included in a pathname list.
   * @param pathname The abstract pathname to be tested
   * @return `true` if and only if `pathname` should be included
   */
  public boolean accept(File pathname);
}
