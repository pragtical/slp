import java.nio.file.attribute.AttributeView;

/**
 * An object that provides a read-only or updatable view of non-opaque values associated with an object in a filesystem.
 */
public interface AttributeView {

  /**
   * Returns the name of the attribute view.
   * @return the name of the attribute view
   */
  public String name();
}
