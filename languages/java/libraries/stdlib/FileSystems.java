import java.nio.file.FileSystems;

/**
 * Factory methods for file systems.
 */
public class FileSystems {

  /**
   * Returns the default `FileSystem`.
   * @return the default file system
   */
  public static FileSystem getDefault();

  /**
   * Returns a reference to an existing `FileSystem`.
   * @param uri the URI to locate the file system
   * @return the reference to the file system
   * @throws IllegalArgumentException if the pre-conditions for the `uri` parameter are not met
   * @throws FileSystemNotFoundException if the file system, identified by the URI, does not exist
   * @throws ProviderNotFoundException if a provider supporting the URI scheme is not installed
   */
  public static FileSystem getFileSystem(URI uri);

  /**
   * Constructs a new file system that is identified by a `URI`
   * @param uri the URI identifying the file system
   * @param env a map of provider specific properties to configure the file system; may be empty
   * @return a new file system
   * @throws FileSystemAlreadyExistsException if the file system has already been created
   * @throws ProviderNotFoundException if a provider supporting the URI scheme is not installed
   * @throws IOException if an I/O error occurs creating the file system
   */
  public static FileSystem newFileSystem(URI uri, Map<String, ?> env);

  /**
   * Constructs a new file system that is identified by a `URI`
   * @param uri the URI identifying the file system
   * @param env a map of provider specific properties to configure the file system; may be empty
   * @param loader the class loader to locate the provider or `null` to only attempt to locate an installed provider
   * @return a new file system
   * @throws FileSystemAlreadyExistsException if the URI scheme identifies an installed provider and the file system has already been created
   * @throws ProviderNotFoundException if a provider supporting the URI scheme is not found
   * @throws ServiceConfigurationError when an error occurs while loading a service provider
   * @throws IOException an I/O error occurs creating the file system
   */
  public static FileSystem newFileSystem(URI uri, Map<String, ?> env, ClassLoader loader);

  /**
   * Constructs a new `FileSystem` to access the contents of a file as a file system.
   * @param path the path to the file
   * @param loader the class loader to locate the provider or `null` to only attempt to locate an installed provider
   * @return a new file system
   * @throws ProviderNotFoundException if a provider supporting this file type cannot be located
   * @throws ServiceConfigurationError when an error occurs while loading a service provider
   * @throws IOException if an I/O error occurs
   */
  public static FileSystem newFileSystem(Path path, ClassLoader loader);

  /**
   * Constructs a new `FileSystem` to access the contents of a file as a file system.
   * @param path the path to the file
   * @param env a map of provider specific properties to configure the file system; may be empty
   * @return a new file system
   * @throws IllegalArgumentException if the `env` parameter does not contain properties required by the provider, contains an invalid combination of properties and values, or contains an invalid property value
   * @throws ProviderNotFoundException if a provider supporting this file type cannot be located
   * @throws ServiceConfigurationError when an error occurs while loading a service provider
   * @throws IOException if an I/O error occurs
   */
  public static FileSystem newFileSystem(Path path, Map<String, ?> env);

  /**
   * Constructs a new `FileSystem` to access the contents of a file as a file system.
   * @param path the path to the file
   * @return a new file system
   * @throws ProviderNotFoundException if a provider supporting this file type cannot be located
   * @throws ServiceConfigurationError when an error occurs while loading a service provider
   * @throws IOException if an I/O error occurs
   */
  public static FileSystem newFileSystem(Path path);

  /**
   * Constructs a new `FileSystem` to access the contents of a file as a file system.
   * @param path the path to the file
   * @param env a map of provider specific properties to configure the file system; may be empty
   * @param loader the class loader to locate the provider or `null` to only attempt to locate an installed provider
   * @return a new file system
   * @throws IllegalArgumentException if the `env` parameter does not contain properties required by the provider, contains an invalid combination of properties and values, or contains an invalid property value
   * @throws ProviderNotFoundException if a provider supporting this file type cannot be located
   * @throws ServiceConfigurationError when an error occurs while loading a service provider
   * @throws IOException if an I/O error occurs
   */
  public static FileSystem newFileSystem(Path path, Map<String, ?> env, ClassLoader loader);
}
