import java.nio.file.attribute.AclEntryType;

/**
 * A typesafe enumeration of the access control entry types.
 */
public class AclEntryType {

  /**
   * Return the AclEntryType constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static AclEntryType[] values();

  /**
   * Look up a AclEntryType constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static AclEntryType valueOf(String name);

  /**
   * Explicitly grants access to a file or directory.
   */
  public static final AclEntryType ALLOW;

  /**
   * Explicitly denies access to a file or directory.
   */
  public static final AclEntryType DENY;

  /**
   * Log, in a system dependent way, the access specified in the permissions component of the ACL entry.
   */
  public static final AclEntryType AUDIT;

  /**
   * Generate an alarm, in a system dependent way, the access specified in the permissions component of the ACL entry.
   */
  public static final AclEntryType ALARM;
}
