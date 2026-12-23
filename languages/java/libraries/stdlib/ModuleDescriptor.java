import java.lang.module.ModuleDescriptor;

/**
 * A module descriptor.
 */
public class ModuleDescriptor extends Comparable {

  /**
   * Returns the module name.
   * @return The module name
   */
  public String name();

  /**
   * Returns the set of module modifiers.
   * @return A possibly-empty unmodifiable set of modifiers
   */
  public Set<Modifier> modifiers();

  /**
   * Returns the set of the `module flags`.
   * @return A possibly-empty unmodifiable set of module flags
   */
  public Set<AccessFlag> accessFlags();

  /**
   * Returns `true` if this is an open module.
   * @return `true` if this is an open module
   */
  public boolean isOpen();

  /**
   * Returns `true` if this is an automatic module.
   * @return `true` if this is an automatic module
   */
  public boolean isAutomatic();

  /**
   * Returns the set of `Requires` objects representing the module dependences.
   * @return A possibly-empty unmodifiable set of `Requires` objects
   */
  public Set<Requires> requires();

  /**
   * Returns the set of `Exports` objects representing the exported packages.
   * @return A possibly-empty unmodifiable set of exported packages
   */
  public Set<Exports> exports();

  /**
   * Returns the set of `Opens` objects representing the open packages.
   * @return A possibly-empty unmodifiable set of open packages
   */
  public Set<Opens> opens();

  /**
   * Returns the set of service dependences.
   * @return A possibly-empty unmodifiable set of the `binary names` of the service types used
   */
  public Set<String> uses();

  /**
   * Returns the set of `Provides` objects representing the services that the module provides.
   * @return The possibly-empty unmodifiable set of the services that this module provides
   */
  public Set<Provides> provides();

  /**
   * Returns the module version.
   * @return This module's version, or an empty `Optional` if the module does not have a version or the version is `unparseable`
   */
  public Optional<Version> version();

  /**
   * Returns the string with the possibly-unparseable version of the module.
   * @return The string containing the version of the module or an empty `Optional` if the module does not have a version
   */
  public Optional<String> rawVersion();

  /**
   * Returns a string containing the module name and, if present, its version.
   * @return A string containing the module name and, if present, its version
   */
  public String toNameAndVersion();

  /**
   * Returns the module main class.
   * @return The `binary name` of the module's main class
   */
  public Optional<String> mainClass();

  /**
   * Returns the set of all packages in the module.
   * @return A possibly-empty unmodifiable set of the packages in the module
   */
  public Set<String> packages();

  /**
   * Compares this module descriptor to another.
   * @param that The module descriptor to compare
   * @return A negative integer, zero, or a positive integer if this module descriptor is less than, equal to, or greater than the given module descriptor
   */
  public int compareTo(ModuleDescriptor that);

  /**
   * Tests this module descriptor for equality with the given object.
   * @param ob the object to which this object is to be compared
   * @return `true` if, and only if, the given object is a module descriptor that is equal to this module descriptor
   */
  public boolean equals(Object ob);

  /**
   * Computes a hash code for this module descriptor.
   * @return The hash-code value for this module descriptor
   */
  public int hashCode();

  /**
   * Returns a string describing the module.
   * @return A string describing the module
   */
  public String toString();

  /**
   * Instantiates a builder to build a module descriptor.
   * @param name The module name
   * @param ms The set of module modifiers
   * @return A new builder
   * @throws IllegalArgumentException If the module name is `null` or is not a legal module name, or the set of modifiers contains `AUTOMATIC` with other modifiers
   */
  public static Builder newModule(String name, Set<Modifier> ms);

  /**
   * Instantiates a builder to build a module descriptor for a normal module.
   * @param name The module name
   * @return A new builder
   * @throws IllegalArgumentException If the module name is `null` or is not a legal module name
   */
  public static Builder newModule(String name);

  /**
   * Instantiates a builder to build a module descriptor for an open module.
   * @param name The module name
   * @return A new builder that builds an open module
   * @throws IllegalArgumentException If the module name is `null` or is not a legal module name
   */
  public static Builder newOpenModule(String name);

  /**
   * Instantiates a builder to build a module descriptor for an automatic module.
   * @param name The module name
   * @return A new builder that builds an automatic module
   * @throws IllegalArgumentException If the module name is `null` or is not a legal module name
   */
  public static Builder newAutomaticModule(String name);

  /**
   * Reads the binary form of a module declaration from an input stream as a module descriptor.
   * @param in The input stream
   * @param packageFinder A supplier that can produce the set of packages
   * @return The module descriptor
   * @throws InvalidModuleDescriptorException If an invalid module descriptor is detected or the set of packages returned by the `packageFinder` does not include all of the packages obtained from the module descriptor
   * @throws IOException If an I/O error occurs reading from the input stream or `UncheckedIOException` is thrown by the package finder
   */
  public static ModuleDescriptor read(InputStream in, Supplier<Set<String>> packageFinder);

  /**
   * Reads the binary form of a module declaration from an input stream as a module descriptor.
   * @param in The input stream
   * @return The module descriptor
   * @throws InvalidModuleDescriptorException If an invalid module descriptor is detected
   * @throws IOException If an I/O error occurs reading from the input stream
   */
  public static ModuleDescriptor read(InputStream in);

  /**
   * Reads the binary form of a module declaration from a byte buffer as a module descriptor.
   * @param bb The byte buffer
   * @param packageFinder A supplier that can produce the set of packages
   * @return The module descriptor
   * @throws InvalidModuleDescriptorException If an invalid module descriptor is detected or the set of packages returned by the `packageFinder` does not include all of the packages obtained from the module descriptor
   */
  public static ModuleDescriptor read(ByteBuffer bb, Supplier<Set<String>> packageFinder);

  /**
   * Reads the binary form of a module declaration from a byte buffer as a module descriptor.
   * @param bb The byte buffer
   * @return The module descriptor
   * @throws InvalidModuleDescriptorException If an invalid module descriptor is detected
   */
  public static ModuleDescriptor read(ByteBuffer bb);
}
