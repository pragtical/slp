import java.util.SequencedSet;

/**
 * A collection that is both a `SequencedCollection` and a `Set`.
 */
public interface SequencedSet extends SequencedCollection, Set {

  /**
   * Returns a reverse-ordered view of this collection.
   * @return a reverse-ordered view of this collection
   */
  public SequencedSet<E> reversed();
}
