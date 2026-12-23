import java.nio.file.StandardWatchEventKinds;

/**
 * Defines the standard event kinds.
 */
public class StandardWatchEventKinds {

  /**
   * A special event to indicate that events may have been lost or discarded.
   */
  public static final WatchEvent.Kind<Object> OVERFLOW;

  /**
   * Directory entry created.
   */
  public static final WatchEvent.Kind<Path> ENTRY_CREATE;

  /**
   * Directory entry deleted.
   */
  public static final WatchEvent.Kind<Path> ENTRY_DELETE;

  /**
   * Directory entry modified.
   */
  public static final WatchEvent.Kind<Path> ENTRY_MODIFY;
}
