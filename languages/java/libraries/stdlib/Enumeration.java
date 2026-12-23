import java.util.Enumeration;

/**
 * An object that implements the Enumeration interface generates a series of elements, one at a time.
 */
public interface Enumeration {

  /**
   * Tests if this enumeration contains more elements.
   * @return `true` if and only if this enumeration object contains at least one more element to provide; `false` otherwise.
   */
  public boolean hasMoreElements();

  /**
   * Returns the next element of this enumeration if this enumeration object has at least one more element to provide.
   * @return the next element of this enumeration.
   * @throws NoSuchElementException if no more elements exist.
   */
  public E nextElement();

  /**
   * Returns an `Iterator` that traverses the remaining elements covered by this enumeration.
   * @return an Iterator representing the remaining elements of this Enumeration
   */
  public Iterator<E> asIterator();
}
