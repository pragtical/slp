import java.nio.file.DirectoryStream;

/**
 * An object to iterate over the entries in a directory.
 */
public interface DirectoryStream extends Closeable, Iterable {

  /**
   * Returns the iterator associated with this `DirectoryStream`.
   * @return the iterator associated with this `DirectoryStream`
   * @throws IllegalStateException if this directory stream is closed or the iterator has already been returned
   */
  public Iterator<T> iterator();
}
