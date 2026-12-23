import java.nio.file.attribute.AclEntryFlag;

/**
 * Defines the flags for used by the flags component of an ACL `entry`.
 */
public class AclEntryFlag {

  /**
   * Return the AclEntryFlag constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static AclEntryFlag[] values();

  /**
   * Look up a AclEntryFlag constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static AclEntryFlag valueOf(String name);

  /**
   * Can be placed on a directory and indicates that the ACL entry should be added to each new non-directory file created.
   */
  public static final AclEntryFlag FILE_INHERIT;

  /**
   * Can be placed on a directory and indicates that the ACL entry should be added to each new directory created.
   */
  public static final AclEntryFlag DIRECTORY_INHERIT;

  /**
   * Can be placed on a directory to indicate that the ACL entry should not be placed on the newly created directory which is inheritable by subdirectories of the created directory.
   */
  public static final AclEntryFlag NO_PROPAGATE_INHERIT;

  /**
   * Can be placed on a directory but does not apply to the directory, only to newly created files/directories as specified by the `#FILE_INHERIT` and `#DIRECTORY_INHERIT` flags.
   */
  public static final AclEntryFlag INHERIT_ONLY;
}
