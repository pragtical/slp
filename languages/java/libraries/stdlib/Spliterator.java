import java.util.Spliterator;

/**
 * An object for traversing and partitioning elements of a source.
 */
public interface Spliterator {

  /**
   * If a remaining element exists: performs the given action on it, returning `true`; else returns `false`.
   * @param action The action whose operation is performed at-most once
   * @return `false` if no remaining elements existed upon entry to this method, else `true`.
   * @throws NullPointerException if the specified action is null
   */
  public boolean tryAdvance(Consumer<? super T> action);

  /**
   * Performs the given action for each remaining element, sequentially in the current thread, until all elements have been processed or the action throws an exception.
   * @param action The action
   * @throws NullPointerException if the specified action is null
   */
  public void forEachRemaining(Consumer<? super T> action);

  /**
   * If this spliterator can be partitioned, returns a Spliterator covering elements, that will, upon return from this method, not be covered by this Spliterator.
   * @return a `Spliterator` covering some portion of the elements, or `null` if this spliterator cannot be split
   */
  public Spliterator<T> trySplit();

  /**
   * Returns an estimate of the number of elements that would be encountered by a `#forEachRemaining` traversal, or returns `Long#MAX_VALUE` if infinite, unknown, or too expensive to compute.
   * @return the estimated size, or `Long.MAX_VALUE` if infinite, unknown, or too expensive to compute.
   */
  public long estimateSize();

  /**
   * Convenience method that returns `#estimateSize()` if this Spliterator is `#SIZED`, else `-1`.
   * @return the exact size, if known, else `-1`.
   */
  public long getExactSizeIfKnown();

  /**
   * Returns a set of characteristics of this Spliterator and its elements.
   * @return a representation of characteristics
   */
  public int characteristics();

  /**
   * Returns `true` if this Spliterator's `#characteristics` contain all of the given characteristics.
   * @param characteristics the characteristics to check for
   * @return `true` if all the specified characteristics are present, else `false`
   */
  public boolean hasCharacteristics(int characteristics);

  /**
   * If this Spliterator's source is `#SORTED` by a `Comparator`, returns that `Comparator`.
   * @return a Comparator, or `null` if the elements are sorted in the natural order.
   * @throws IllegalStateException if the spliterator does not report a characteristic of `SORTED`.
   */
  public Comparator<? super T> getComparator();

  /**
   * Characteristic value signifying that an encounter order is defined for elements.
   */
  public static final int ORDERED;

  /**
   * Characteristic value signifying that, for each pair of encountered elements `x, y`, `!x.equals(y)`.
   */
  public static final int DISTINCT;

  /**
   * Characteristic value signifying that encounter order follows a defined sort order.
   */
  public static final int SORTED;

  /**
   * Characteristic value signifying that the value returned from `estimateSize()` prior to traversal or splitting represents a finite size that, in the absence of structural source modification, represents an exact count of the number of elements that would be encountered by a complete traversal.
   */
  public static final int SIZED;

  /**
   * Characteristic value signifying that the source guarantees that encountered elements will not be `null`.
   */
  public static final int NONNULL;

  /**
   * Characteristic value signifying that the element source cannot be structurally modified; that is, elements cannot be added, replaced, or removed, so such changes cannot occur during traversal.
   */
  public static final int IMMUTABLE;

  /**
   * Characteristic value signifying that the element source may be safely concurrently modified (allowing additions, replacements, and/or removals) by multiple threads without external synchronization.
   */
  public static final int CONCURRENT;

  /**
   * Characteristic value signifying that all Spliterators resulting from `trySplit()` will be both `#SIZED` and `#SUBSIZED`.
   */
  public static final int SUBSIZED;
}
