import java.nio.file.attribute.AclEntry;

/**
 * An entry in an access control list (ACL).
 */
public class AclEntry {

  /**
   * Constructs a new builder.
   * @return a new builder
   */
  public static Builder newBuilder();

  /**
   * Constructs a new builder with the components of an existing ACL entry.
   * @param entry an ACL entry
   * @return a new builder
   */
  public static Builder newBuilder(AclEntry entry);

  /**
   * Returns the ACL entry type.
   * @return the ACL entry type
   */
  public AclEntryType type();

  /**
   * Returns the principal component.
   * @return the principal component
   */
  public UserPrincipal principal();

  /**
   * Returns a copy of the permissions component.
   * @return the permissions component
   */
  public Set<AclEntryPermission> permissions();

  /**
   * Returns a copy of the flags component.
   * @return the flags component
   */
  public Set<AclEntryFlag> flags();

  /**
   * Compares the specified object with this ACL entry for equality.
   * @param ob the object to which this object is to be compared
   * @return `true` if, and only if, the given object is an AclEntry that is identical to this AclEntry
   */
  public boolean equals(Object ob);

  /**
   * Returns the hash-code value for this ACL entry.
   */
  public int hashCode();

  /**
   * Returns the string representation of this ACL entry.
   * @return the string representation of this entry
   */
  public String toString();
}
