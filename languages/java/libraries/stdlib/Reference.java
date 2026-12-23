import java.lang.ref.Reference;

/**
 * Abstract base class for reference objects.
 */
public class Reference {

  /**
   * Returns this reference object's referent.
   * @return The object to which this reference refers, or `null` if this reference object has been cleared
   */
  public T get();

  /**
   * Tests if the referent of this reference object is `obj`.
   * @param obj the object to compare with this reference object's referent
   * @return `true` if `obj` is the referent of this reference object
   */
  public boolean refersTo(T obj);

  /**
   * Clears this reference object.
   */
  public void clear();

  /**
   * Tests if this reference object is in its associated queue, if any.
   * @return `true` if and only if this reference object is in its associated queue (if any).
   */
  public boolean isEnqueued();

  /**
   * Clears this reference object, then attempts to add it to the queue with which it is registered, if any.
   * @return `true` if this reference object was successfully enqueued; `false` if it was already enqueued or if it was not registered with a queue when it was created
   */
  public boolean enqueue();

  /**
   * Ensures that the given object remains strongly reachable.
   * @param ref the reference to the object to keep strongly reachable. If `null`, this method has no effect.
   */
  public static void reachabilityFence(Object ref);
}
