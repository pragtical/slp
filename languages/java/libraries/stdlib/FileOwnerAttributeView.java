import java.nio.file.attribute.FileOwnerAttributeView;

/**
 * A file attribute view that supports reading or updating the owner of a file.
 */
public interface FileOwnerAttributeView extends FileAttributeView {

  /**
   * Returns the name of the attribute view.
   */
  public String name();

  /**
   * Read the file owner.
   * @return the file owner
   * @throws IOException if an I/O error occurs
   */
  public UserPrincipal getOwner();

  /**
   * Updates the file owner.
   * @param owner the new file owner
   * @throws IOException if an I/O error occurs, or the `owner` parameter is a group and this implementation does not support setting the owner to a group
   */
  public void setOwner(UserPrincipal owner);
}
