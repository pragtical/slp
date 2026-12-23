import java.lang.annotation.Retention;

/**
 * Indicates how long annotations with the annotated interface are to be retained.
 */
public interface Retention {

  /**
   * Returns the retention policy.
   */
  public RetentionPolicy value();
}
