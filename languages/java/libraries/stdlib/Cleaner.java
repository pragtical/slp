import java.lang.ref.Cleaner;

/**
 * `Cleaner` manages a set of object references and corresponding cleaning actions.
 */
public class Cleaner {

  /**
   * Returns a new `Cleaner`.
   * @return a new `Cleaner`
   */
  public static Cleaner create();

  /**
   * Returns a new `Cleaner` using a `Thread` from the `ThreadFactory`.
   * @param threadFactory a `ThreadFactory` to return a new `Thread` to process cleaning actions
   * @return a new `Cleaner`
   * @throws IllegalThreadStateException if the thread from the thread factory was `not a new thread`.
   */
  public static Cleaner create(ThreadFactory threadFactory);

  /**
   * Registers an object and a cleaning action to run when the object becomes phantom reachable.
   * @param obj the object to monitor
   * @param action a `Runnable` to invoke when the object becomes phantom reachable
   * @return a `Cleanable` instance
   */
  public Cleanable register(Object obj, Runnable action);
}
