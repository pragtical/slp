import groovy.grape.GrapeUtil;

/** Use `groovy.grape.GrapeUtil` to access these members. */
class GrapeUtil {

  /** Adds a URI to a classloader's classpath via reflection. */
  static void addURL(ClassLoader loader, URI uri);

  /** Checks whether the discovered services include a Groovy runner provider. */
  static boolean checkForRunner(Collection<String> services);

  /** Processes and registers category methods (extension modules) from a JAR file. */
  static void processExtensionMethods(ClassLoader loader, File file);

  /** Searches the given File for known service provider configuration files to process. */
  static Collection<String> processMetaInfServices(ClassLoader loader, File f);

  /** Processes and registers Groovy runner implementations from a service provider file. */
  static void processRunners(InputStream is, String name, ClassLoader loader);

  /** Loads Groovy runners for the specified class loader. */
  static void registryLoad(ClassLoader classLoader);

}
