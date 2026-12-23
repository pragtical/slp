import java.util.concurrent.Flow;

/**
 * Interrelated interfaces and static methods for establishing flow-controlled components in which `Publishers` produce items consumed by one or more `Subscribers`, each managed by a `Subscription`.
 */
public class Flow {

  /**
   * Returns a default value for Publisher or Subscriber buffering, that may be used in the absence of other constraints.
   * @return the buffer size value
   */
  public static int defaultBufferSize();
}
