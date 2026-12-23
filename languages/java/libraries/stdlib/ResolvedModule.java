import java.lang.module.ResolvedModule;

/**
 * A module in a graph of resolved modules.
 */
public class ResolvedModule {

  /**
   * Returns the configuration that this resolved module is in.
   * @return The configuration that this resolved module is in
   */
  public Configuration configuration();

  /**
   * Returns the reference to the module's content.
   * @return The reference to the module's content
   */
  public ModuleReference reference();

  /**
   * Returns the module name.
   * @return The module name
   */
  public String name();

  /**
   * Returns the set of resolved modules that this resolved module reads.
   * @return A possibly-empty unmodifiable set of resolved modules that this resolved module reads
   */
  public Set<ResolvedModule> reads();

  /**
   * Computes a hash code for this resolved module.
   * @return The hash-code value for this resolved module
   */
  public int hashCode();

  /**
   * Tests this resolved module for equality with the given object.
   * @param ob the object to which this object is to be compared
   * @return `true` if, and only if, the given object is a module reference that is equal to this module reference
   */
  public boolean equals(Object ob);

  /**
   * Returns a string describing this resolved module.
   * @return A string describing this resolved module
   */
  public String toString();
}
