import java.util.concurrent.atomic.AtomicStampedReference;

/**
 * An `AtomicStampedReference` maintains an object reference along with an integer "stamp", that can be updated atomically.
 */
public class AtomicStampedReference {

  /**
   * Creates a new `AtomicStampedReference` with the given initial values.
   * @param initialRef the initial reference
   * @param initialStamp the initial stamp
   */
  public AtomicStampedReference(V initialRef, int initialStamp);

  /**
   * Returns the current value of the reference.
   * @return the current value of the reference
   */
  public V getReference();

  /**
   * Returns the current value of the stamp.
   * @return the current value of the stamp
   */
  public int getStamp();

  /**
   * Returns the current values of both the reference and the stamp.
   * @param stampHolder an array of size of at least one. On return, `stampHolder[0]` will hold the value of the stamp.
   * @return the current value of the reference
   */
  public V get(int[] stampHolder);

  /**
   * Atomically sets the value of both the reference and stamp to the given update values if the current reference is `==` to the expected reference and the current stamp is equal to the expected stamp.
   * @param expectedReference the expected value of the reference
   * @param newReference the new value for the reference
   * @param expectedStamp the expected value of the stamp
   * @param newStamp the new value for the stamp
   * @return `true` if successful
   */
  public boolean weakCompareAndSet(V expectedReference, V newReference, int expectedStamp, int newStamp);

  /**
   * Atomically sets the value of both the reference and stamp to the given update values if the current reference is `==` to the expected reference and the current stamp is equal to the expected stamp.
   * @param expectedReference the expected value of the reference
   * @param newReference the new value for the reference
   * @param expectedStamp the expected value of the stamp
   * @param newStamp the new value for the stamp
   * @return `true` if successful
   */
  public boolean compareAndSet(V expectedReference, V newReference, int expectedStamp, int newStamp);

  /**
   * Unconditionally sets the value of both the reference and stamp.
   * @param newReference the new value for the reference
   * @param newStamp the new value for the stamp
   */
  public void set(V newReference, int newStamp);

  /**
   * Atomically sets the value of the stamp to the given update value if the current reference is `==` to the expected reference.
   * @param expectedReference the expected value of the reference
   * @param newStamp the new value for the stamp
   * @return `true` if successful
   */
  public boolean attemptStamp(V expectedReference, int newStamp);
}
