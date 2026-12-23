import java.lang.module.ModuleFinder;

/**
 * A finder of modules.
 */
public interface ModuleFinder {

  /**
   * Finds a reference to a module of a given name.
   * @param name The name of the module to find
   * @return A reference to a module with the given name or an empty `Optional` if not found
   * @throws FindException If an error occurs finding the module
   */
  public Optional<ModuleReference> find(String name);

  /**
   * Returns the set of all module references that this finder can locate.
   * @return The set of all module references that this finder locates
   * @throws FindException If an error occurs finding all modules
   */
  public Set<ModuleReference> findAll();

  /**
   * Returns a module finder that locates the system modules.
   * @return A `ModuleFinder` that locates the system modules
   */
  public static ModuleFinder ofSystem();

  /**
   * Returns a module finder that locates modules on the file system by searching a sequence of directories and/or packaged modules.
   * @param entries A possibly-empty array of paths to directories of modules or paths to packaged or exploded modules
   * @return A `ModuleFinder` that locates modules on the file system
   */
  public static ModuleFinder of(Path... entries);

  /**
   * Returns a module finder that is composed from a sequence of zero or more module finders.
   * @param finders The array of module finders
   * @return A `ModuleFinder` that composes a sequence of module finders
   */
  public static ModuleFinder compose(ModuleFinder... finders);
}
