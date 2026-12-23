import java.nio.file.attribute.AclFileAttributeView;

/**
 * A file attribute view that supports reading or updating a file's Access Control Lists (ACL) or file owner attributes.
 */
public interface AclFileAttributeView extends FileOwnerAttributeView {

  /**
   * Returns the name of the attribute view.
   */
  public String name();

  /**
   * Reads the access control list.
   * @return an ordered list of `entries` representing the ACL
   * @throws IOException if an I/O error occurs
   */
  public List<AclEntry> getAcl();

  /**
   * Updates (replace) the access control list.
   * @param acl the new access control list
   * @throws IOException if an I/O error occurs or the ACL is invalid
   */
  public void setAcl(List<AclEntry> acl);
}
