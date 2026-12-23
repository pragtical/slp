import java.util.AbstractSet;

/**
 * This class provides a skeletal implementation of the `Set` interface to minimize the effort required to implement this interface.
 */
public class AbstractSet extends AbstractCollection, Set {

  /**
   * Compares the specified object with this set for equality.
   * @param o object to be compared for equality with this set
   * @return `true` if the specified object is equal to this set
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this set.
   * @return the hash code value for this set
   */
  public int hashCode();

  /**
   * Removes from this set all of its elements that are contained in the specified collection (optional operation).
   * @param c collection containing elements to be removed from this set
   * @return `true` if this set changed as a result of the call
   * @throws UnsupportedOperationException if the `removeAll` operation is not supported by this set
   * @throws ClassCastException if the class of an element of this set is incompatible with the specified collection (optional)
   * @throws NullPointerException if this set contains a null element and the specified collection does not permit null elements (optional), or if the specified collection is null
   */
  public boolean removeAll(Collection<?> c);
}
