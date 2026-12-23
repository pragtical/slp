import java.util.concurrent.ThreadFactory;

/**
 * An object that creates new threads on demand.
 */
public interface ThreadFactory {

  /**
   * Constructs a new unstarted `Thread` to run the given runnable.
   * @param r a runnable to be executed by new thread instance
   * @return constructed thread, or `null` if the request to create a thread is rejected
   */
  public Thread newThread(Runnable r);
}
