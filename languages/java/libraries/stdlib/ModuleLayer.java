/**
 * A layer of modules in the Java virtual machine.
 */
public class ModuleLayer {

  /**
   * Creates a new module layer, with this layer as its parent, by defining the modules in the given `Configuration` to the Java virtual machine.
   * @param cf The configuration for the layer
   * @param parentLoader The parent class loader for the class loader created by this method; may be `null` for the bootstrap class loader
   * @return The newly created layer
   * @throws IllegalArgumentException If the given configuration has more than one parent or the parent of the configuration is not the configuration for this layer
   * @throws LayerInstantiationException If the layer cannot be created for any of the reasons specified by the static `defineModulesWithOneLoader` method
   */
  public ModuleLayer defineModulesWithOneLoader(Configuration cf, ClassLoader parentLoader);

  /**
   * Creates a new module layer, with this layer as its parent, by defining the modules in the given `Configuration` to the Java virtual machine.
   * @param cf The configuration for the layer
   * @param parentLoader The parent class loader for each of the class loaders created by this method; may be `null` for the bootstrap class loader
   * @return The newly created layer
   * @throws IllegalArgumentException If the given configuration has more than one parent or the parent of the configuration is not the configuration for this layer
   * @throws LayerInstantiationException If the layer cannot be created for any of the reasons specified by the static `defineModulesWithManyLoaders` method
   */
  public ModuleLayer defineModulesWithManyLoaders(Configuration cf, ClassLoader parentLoader);

  /**
   * Creates a new module layer, with this layer as its parent, by defining the modules in the given `Configuration` to the Java virtual machine.
   * @param cf The configuration for the layer
   * @param clf The function to map a module name to a class loader
   * @return The newly created layer
   * @throws IllegalArgumentException If the given configuration has more than one parent or the parent of the configuration is not the configuration for this layer
   * @throws LayerInstantiationException If the layer cannot be created for any of the reasons specified by the static `defineModules` method
   */
  public ModuleLayer defineModules(Configuration cf, Function<String, ClassLoader> clf);

  /**
   * Creates a new module layer by defining the modules in the given `Configuration` to the Java virtual machine.
   * @param cf The configuration for the layer
   * @param parentLayers The list of parent layers in search order
   * @param parentLoader The parent class loader for the class loader created by this method; may be `null` for the bootstrap class loader
   * @return A controller that controls the newly created layer
   * @throws IllegalArgumentException If the parent(s) of the given configuration do not match the configuration of the parent layers, including order
   * @throws LayerInstantiationException If all modules cannot be defined to the same class loader for any of the reasons listed above
   */
  public static Controller defineModulesWithOneLoader(Configuration cf, List<ModuleLayer> parentLayers, ClassLoader parentLoader);

  /**
   * Creates a new module layer by defining the modules in the given `Configuration` to the Java virtual machine.
   * @param cf The configuration for the layer
   * @param parentLayers The list of parent layers in search order
   * @param parentLoader The parent class loader for each of the class loaders created by this method; may be `null` for the bootstrap class loader
   * @return A controller that controls the newly created layer
   * @throws IllegalArgumentException If the parent(s) of the given configuration do not match the configuration of the parent layers, including order
   * @throws LayerInstantiationException If the layer cannot be created because the configuration contains a module named "`java.base`" or a module contains a package named "`java`" or a package with a name starting with "`java.`"
   */
  public static Controller defineModulesWithManyLoaders(Configuration cf, List<ModuleLayer> parentLayers, ClassLoader parentLoader);

  /**
   * Creates a new module layer by defining the modules in the given `Configuration` to the Java virtual machine.
   * @param cf The configuration for the layer
   * @param parentLayers The list of parent layers in search order
   * @param clf The function to map a module name to a class loader
   * @return A controller that controls the newly created layer
   * @throws IllegalArgumentException If the parent(s) of the given configuration do not match the configuration of the parent layers, including order
   * @throws LayerInstantiationException If creating the layer fails for any of the reasons listed above
   */
  public static Controller defineModules(Configuration cf, List<ModuleLayer> parentLayers, Function<String, ClassLoader> clf);

  /**
   * Returns the configuration for this layer.
   * @return The configuration for this layer
   */
  public Configuration configuration();

  /**
   * Returns an unmodifiable list of this layer's parents, in search order.
   * @return A possibly-empty unmodifiable list of this layer's parents
   */
  public List<ModuleLayer> parents();

  /**
   * Returns an unmodifiable set of the modules in this layer.
   * @return A possibly-empty unmodifiable set of the modules in this layer
   */
  public Set<Module> modules();

  /**
   * Returns the module with the given name in this layer, or if not in this layer, the `parent` layers.
   * @param name The name of the module to find
   * @return The module with the given name or an empty `Optional` if there isn't a module with this name in this layer or any parent layer
   */
  public Optional<Module> findModule(String name);

  /**
   * Returns the `ClassLoader` for the module with the given name.
   * @param name The name of the module to find
   * @return The ClassLoader that the module is defined to
   * @throws IllegalArgumentException if a module of the given name is not defined in this layer or any parent of this layer
   */
  public ClassLoader findLoader(String name);

  /**
   * Returns a string describing this module layer.
   * @return A possibly empty string describing this module layer
   */
  public String toString();

  /**
   * Returns the empty layer.
   * @return The empty layer
   */
  public static ModuleLayer empty();

  /**
   * Returns the boot layer.
   * @return The boot layer
   */
  public static ModuleLayer boot();
}
