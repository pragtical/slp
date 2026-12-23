import java.util.ServiceLoader;

/**
 * A facility to load implementations of a service.
 */
public class ServiceLoader extends Iterable {

  /**
   * Returns an iterator to lazily load and instantiate the available providers of this loader's service.
   * @return An iterator that lazily loads providers for this loader's service
   */
  public Iterator<S> iterator();

  /**
   * Returns a stream to lazily load available providers of this loader's service.
   * @return A stream that lazily loads providers for this loader's service
   */
  public Stream<Provider<S>> stream();

  /**
   * Creates a new service loader for the given service.
   * @param service The interface or abstract class representing the service
   * @param loader The class loader to be used to load provider-configuration files and provider classes, or `null` if the system class loader (or, failing that, the bootstrap class loader) is to be used
   * @return A new service loader
   * @throws ServiceConfigurationError if the service type is not accessible to the caller or the caller is in an explicit module and its module descriptor does not declare that it uses `service`
   */
  public static ServiceLoader<S> load(Class<S> service, ClassLoader loader);

  /**
   * Creates a new service loader for the given service type, using the current thread's `context class loader`.
   * @param service The interface or abstract class representing the service
   * @return A new service loader
   * @throws ServiceConfigurationError if the service type is not accessible to the caller or the caller is in an explicit module and its module descriptor does not declare that it uses `service`
   */
  public static ServiceLoader<S> load(Class<S> service);

  /**
   * Creates a new service loader for the given service type, using the `platform class loader`.
   * @param service The interface or abstract class representing the service
   * @return A new service loader
   * @throws ServiceConfigurationError if the service type is not accessible to the caller or the caller is in an explicit module and its module descriptor does not declare that it uses `service`
   */
  public static ServiceLoader<S> loadInstalled(Class<S> service);

  /**
   * Creates a new service loader for the given service type to load service providers from modules in the given module layer and its ancestors.
   * @param layer The module layer
   * @param service The interface or abstract class representing the service
   * @return A new service loader
   * @throws ServiceConfigurationError if the service type is not accessible to the caller or the caller is in an explicit module and its module descriptor does not declare that it uses `service`
   */
  public static ServiceLoader<S> load(ModuleLayer layer, Class<S> service);

  /**
   * Load the first available service provider of this loader's service.
   * @return The first service provider or empty `Optional` if no service providers are located
   * @throws ServiceConfigurationError If a provider class cannot be loaded for any of the reasons specified in the Errors section above.
   */
  public Optional<S> findFirst();

  /**
   * Clear this loader's provider cache so that all providers will be reloaded.
   */
  public void reload();

  /**
   * Returns a string describing this service.
   * @return A descriptive string
   */
  public String toString();
}
