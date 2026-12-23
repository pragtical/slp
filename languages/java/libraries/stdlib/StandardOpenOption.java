import java.nio.file.StandardOpenOption;

/**
 * Defines the standard open options.
 */
public class StandardOpenOption extends OpenOption {

  /**
   * Return the StandardOpenOption constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static StandardOpenOption[] values();

  /**
   * Look up a StandardOpenOption constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static StandardOpenOption valueOf(String name);

  /**
   * Open for read access.
   */
  public static final StandardOpenOption READ;

  /**
   * Open for write access.
   */
  public static final StandardOpenOption WRITE;

  /**
   * If the file is opened for `#WRITE` access then bytes will be written to the end of the file rather than the beginning.
   */
  public static final StandardOpenOption APPEND;

  /**
   * If the file already exists and it is opened for `#WRITE` access, then its length is truncated to 0.
   */
  public static final StandardOpenOption TRUNCATE_EXISTING;

  /**
   * Create a new file if it does not exist.
   */
  public static final StandardOpenOption CREATE;

  /**
   * Create a new file, failing if the file already exists.
   */
  public static final StandardOpenOption CREATE_NEW;

  /**
   * Delete on close.
   */
  public static final StandardOpenOption DELETE_ON_CLOSE;

  /**
   * Sparse file.
   */
  public static final StandardOpenOption SPARSE;

  /**
   * Requires that every update to the file's content or metadata be written synchronously to the underlying storage device.
   */
  public static final StandardOpenOption SYNC;

  /**
   * Requires that every update to the file's content be written synchronously to the underlying storage device.
   */
  public static final StandardOpenOption DSYNC;
}
