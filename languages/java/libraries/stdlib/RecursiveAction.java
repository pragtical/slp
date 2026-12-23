import java.util.concurrent.RecursiveAction;

/**
 * A recursive resultless `ForkJoinTask`.
 */
public class RecursiveAction extends ForkJoinTask {

  /**
   * Always returns `null`.
   * @return `null` always
   */
  public Void getRawResult();
}
