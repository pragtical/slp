import java.lang.ref.WeakReference;

/**
 * Weak reference objects, which do not prevent their referents from being made finalizable, finalized, and then reclaimed.
 */
public class WeakReference extends Reference {

  /**
   * Creates a new weak reference that refers to the given object.
   * @param referent object the new weak reference will refer to
   */
  public WeakReference(T referent);

  /**
   * Creates a new weak reference that refers to the given object and is registered with the given queue.
   * @param referent object the new weak reference will refer to
   * @param q the queue with which the reference is to be registered, or `null` if registration is not required
   */
  public WeakReference(T referent, ReferenceQueue<? super T> q);
}
