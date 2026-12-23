import java.lang.module.ModuleReference;

/**
 * A reference to a module's content.
 */
public class ModuleReference {

  /**
   * Returns the module descriptor.
   * @return The module descriptor
   */
  public ModuleDescriptor descriptor();

  /**
   * Returns the location of this module's content, if known.
   * @return The location or an empty `Optional` if not known
   */
  public Optional<URI> location();

  /**
   * Opens the module content for reading.
   * @return A `ModuleReader` to read the module
   * @throws IOException If an I/O error occurs
   */
  public ModuleReader open();
}
