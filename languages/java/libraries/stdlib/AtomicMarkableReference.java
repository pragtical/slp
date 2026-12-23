import java.util.concurrent.atomic.AtomicMarkableReference;

/**
 * An `AtomicMarkableReference` maintains an object reference along with a mark bit, that can be updated atomically.
 */
public class AtomicMarkableReference {

  /**
   * Creates a new `AtomicMarkableReference` with the given initial values.
   * @param initialRef the initial reference
   * @param initialMark the initial mark
   */
  public AtomicMarkableReference(V initialRef, boolean initialMark);

  /**
   * Returns the current value of the reference.
   * @return the current value of the reference
   */
  public V getReference();

  /**
   * Returns the current value of the mark.
   * @return the current value of the mark
   */
  public boolean isMarked();

  /**
   * Returns the current values of both the reference and the mark.
   * @param markHolder an array of size of at least one. On return, `markHolder[0]` will hold the value of the mark.
   * @return the current value of the reference
   */
  public V get(boolean[] markHolder);

  /**
   * Atomically sets the value of both the reference and mark to the given update values if the current reference is `==` to the expected reference and the current mark is equal to the expected mark.
   * @param expectedReference the expected value of the reference
   * @param newReference the new value for the reference
   * @param expectedMark the expected value of the mark
   * @param newMark the new value for the mark
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(V expectedReference, V newReference, boolean expectedMark, boolean newMark);

  /**
   * Atomically sets the value of both the reference and mark to the given update values if the current reference is `==` to the expected reference and the current mark is equal to the expected mark.
   * @param expectedReference the expected value of the reference
   * @param newReference the new value for the reference
   * @param expectedMark the expected value of the mark
   * @param newMark the new value for the mark
   * @return `true` if successful
   */
  public boolean compareAndSet(V expectedReference, V newReference, boolean expectedMark, boolean newMark);

  /**
   * Unconditionally sets the value of both the reference and mark.
   * @param newReference the new value for the reference
   * @param newMark the new value for the mark
   */
  public void set(V newReference, boolean newMark);

  /**
   * Atomically sets the value of the mark to the given update value if the current reference is `==` to the expected reference.
   * @param expectedReference the expected value of the reference
   * @param newMark the new value for the mark
   * @return `true` if successful
   */
  public boolean attemptMark(V expectedReference, boolean newMark);
}
