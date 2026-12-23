import java.lang.ref.PhantomReference;

/**
 * Phantom reference objects, which are enqueued after the collector determines that their referents may otherwise be reclaimed.
 */
public class PhantomReference extends Reference {

  /**
   * Returns this reference object's referent.
   * @return `null`
   */
  public T get();

  /**
   * Creates a new phantom reference that refers to the given object and is registered with the given queue.
   * @param referent the object the new phantom reference will refer to
   * @param q the queue with which the reference is to be registered, or `null` if registration is not required
   */
  public PhantomReference(T referent, ReferenceQueue<? super T> q);
}
