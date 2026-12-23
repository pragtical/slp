import java.nio.file.attribute.PosixFilePermission;

/**
 * Defines the bits for use with the `permissions` attribute.
 */
public class PosixFilePermission {

  /**
   * Return the PosixFilePermission constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static PosixFilePermission[] values();

  /**
   * Look up a PosixFilePermission constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static PosixFilePermission valueOf(String name);

  /**
   * Read permission, owner.
   */
  public static final PosixFilePermission OWNER_READ;

  /**
   * Write permission, owner.
   */
  public static final PosixFilePermission OWNER_WRITE;

  /**
   * Execute/search permission, owner.
   */
  public static final PosixFilePermission OWNER_EXECUTE;

  /**
   * Read permission, group.
   */
  public static final PosixFilePermission GROUP_READ;

  /**
   * Write permission, group.
   */
  public static final PosixFilePermission GROUP_WRITE;

  /**
   * Execute/search permission, group.
   */
  public static final PosixFilePermission GROUP_EXECUTE;

  /**
   * Read permission, others.
   */
  public static final PosixFilePermission OTHERS_READ;

  /**
   * Write permission, others.
   */
  public static final PosixFilePermission OTHERS_WRITE;

  /**
   * Execute/search permission, others.
   */
  public static final PosixFilePermission OTHERS_EXECUTE;
}
