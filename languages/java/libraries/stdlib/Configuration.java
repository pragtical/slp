import java.lang.module.Configuration;

/**
 * A configuration that is the result of resolution or resolution with `service binding`.
 */
public class Configuration {

  /**
   * Resolves a collection of root modules, with this configuration as its parent, to create a new configuration.
   * @param before The before module finder to find modules
   * @param after The after module finder to locate modules when not located by the `before` module finder or in parent configurations
   * @param roots The possibly-empty collection of module names of the modules to resolve
   * @return The configuration that is the result of resolving the given root modules
   * @throws FindException If resolution fails for any of the observability-related reasons specified by the static `resolve` method
   * @throws ResolutionException If resolution fails any of the consistency checks specified by the static `resolve` method
   */
  public Configuration resolve(ModuleFinder before, ModuleFinder after, Collection<String> roots);

  /**
   * Resolves a collection of root modules, with service binding, and with this configuration as its parent, to create a new configuration.
   * @param before The before module finder to find modules
   * @param after The after module finder to locate modules when not located by the `before` module finder or in parent configurations
   * @param roots The possibly-empty collection of module names of the modules to resolve
   * @return The configuration that is the result of resolving, with service binding, the given root modules
   * @throws FindException If resolution fails for any of the observability-related reasons specified by the static `resolve` method
   * @throws ResolutionException If resolution fails any of the consistency checks specified by the static `resolve` method
   */
  public Configuration resolveAndBind(ModuleFinder before, ModuleFinder after, Collection<String> roots);

  /**
   * Resolves a collection of root modules to create a configuration.
   * @param before The before module finder to find modules
   * @param parents The list parent configurations in search order
   * @param after The after module finder to locate modules when not located by the `before` module finder or in parent configurations
   * @param roots The possibly-empty collection of module names of the modules to resolve
   * @return The configuration that is the result of resolving the given root modules
   * @throws FindException If resolution fails for any of observability-related reasons specified above
   * @throws ResolutionException If resolution fails for any of the consistency checks specified above
   * @throws IllegalArgumentException If the list of parents is empty, or the list has two or more parents with modules for different target operating systems, architectures, or versions
   */
  public static Configuration resolve(ModuleFinder before, List<Configuration> parents, ModuleFinder after, Collection<String> roots);

  /**
   * Resolves a collection of root modules, with service binding, to create configuration.
   * @param before The before module finder to find modules
   * @param parents The list parent configurations in search order
   * @param after The after module finder to locate modules when not located by the `before` module finder or in parent configurations
   * @param roots The possibly-empty collection of module names of the modules to resolve
   * @return The configuration that is the result of resolving, with service binding, the given root modules
   * @throws FindException If resolution fails for any of the observability-related reasons specified by the static `resolve` method
   * @throws ResolutionException If resolution fails any of the consistency checks specified by the static `resolve` method
   * @throws IllegalArgumentException If the list of parents is empty, or the list has two or more parents with modules for different target operating systems, architectures, or versions
   */
  public static Configuration resolveAndBind(ModuleFinder before, List<Configuration> parents, ModuleFinder after, Collection<String> roots);

  /**
   * Returns the empty configuration.
   * @return The empty configuration
   */
  public static Configuration empty();

  /**
   * Returns an unmodifiable list of this configuration's parents, in search order.
   * @return A possibly-empty unmodifiable list of this parent configurations
   */
  public List<Configuration> parents();

  /**
   * Returns an unmodifiable set of the resolved modules in this configuration.
   * @return A possibly-empty unmodifiable set of the resolved modules in this configuration
   */
  public Set<ResolvedModule> modules();

  /**
   * Finds a resolved module in this configuration, or if not in this configuration, the `parent` configurations.
   * @param name The module name of the resolved module to find
   * @return The resolved module with the given name or an empty `Optional` if there isn't a module with this name in this configuration or any parent configurations
   */
  public Optional<ResolvedModule> findModule(String name);

  /**
   * Returns a string describing this configuration.
   * @return A possibly empty string describing this configuration
   */
  public String toString();
}

/**
 * A Configuration object is responsible for specifying which LoginModules should be used for a particular application, and in what order the LoginModules should be invoked.
 */
public class Configuration {

  /**
   * Get the installed login Configuration.
   * @return the login Configuration. If a Configuration object was set via the `Configuration.setConfiguration` method, then that object is returned. Otherwise, a default Configuration object is returned.
   */
  public static Configuration getConfiguration();

  /**
   * Set the login `Configuration`.
   * @param configuration the new `Configuration`
   */
  public static void setConfiguration(Configuration configuration);

  /**
   * Returns a Configuration object of the specified type.
   * @param type the specified Configuration type. See the Configuration section in the Java Security Standard Algorithm Names Specification for a list of standard Configuration types.
   * @param params parameters for the Configuration, which may be null.
   * @return the new `Configuration` object
   * @throws IllegalArgumentException if the specified parameters are not understood by the `ConfigurationSpi` implementation from the selected `Provider`
   * @throws NoSuchAlgorithmException if no `Provider` supports a `ConfigurationSpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static Configuration getInstance(String type, Configuration.Parameters params);

  /**
   * Returns a Configuration object of the specified type.
   * @param type the specified Configuration type. See the Configuration section in the Java Security Standard Algorithm Names Specification for a list of standard Configuration types.
   * @param params parameters for the Configuration, which may be null.
   * @param provider the provider.
   * @return the new `Configuration` object
   * @throws IllegalArgumentException if the specified provider is `null` or empty, or if the specified parameters are not understood by the `ConfigurationSpi` implementation from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NoSuchAlgorithmException if the specified provider does not support a `ConfigurationSpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static Configuration getInstance(String type, Configuration.Parameters params, String provider);

  /**
   * Returns a Configuration object of the specified type.
   * @param type the specified Configuration type. See the Configuration section in the Java Security Standard Algorithm Names Specification for a list of standard Configuration types.
   * @param params parameters for the Configuration, which may be null.
   * @param provider the Provider.
   * @return the new `Configuration` object
   * @throws IllegalArgumentException if the specified `Provider` is `null`, or if the specified parameters are not understood by the `ConfigurationSpi` implementation from the specified Provider
   * @throws NoSuchAlgorithmException if the specified `Provider` does not support a `ConfigurationSpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static Configuration getInstance(String type, Configuration.Parameters params, Provider provider);

  /**
   * Return the Provider of this Configuration.
   * @return the Provider of this Configuration, or null.
   */
  public Provider getProvider();

  /**
   * Return the type of this Configuration.
   * @return the type of this Configuration, or null.
   */
  public String getType();

  /**
   * Return Configuration parameters.
   * @return Configuration parameters, or null.
   */
  public Configuration.Parameters getParameters();

  /**
   * Retrieve the AppConfigurationEntries for the specified `name` from this Configuration.
   * @param name the name used to index the Configuration.
   * @return an array of AppConfigurationEntries for the specified `name` from this Configuration, or null if there are no entries for the specified `name`
   */
  public AppConfigurationEntry[] getAppConfigurationEntry(String name);

  /**
   * Refresh and reload the Configuration.
   */
  public void refresh();
}
