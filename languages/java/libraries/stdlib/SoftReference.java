import java.lang.ref.SoftReference;

/**
 * Soft reference objects, which are cleared at the discretion of the garbage collector in response to memory demand.
 */
public class SoftReference extends Reference {

  /**
   * Creates a new soft reference that refers to the given object.
   * @param referent object the new soft reference will refer to
   */
  public SoftReference(T referent);

  /**
   * Creates a new soft reference that refers to the given object and is registered with the given queue.
   * @param referent object the new soft reference will refer to
   * @param q the queue with which the reference is to be registered, or `null` if registration is not required
   */
  public SoftReference(T referent, ReferenceQueue<? super T> q);

  /**
   * Returns this reference object's referent.
   * @return The object to which this reference refers, or `null` if this reference object has been cleared
   */
  public T get();
}
