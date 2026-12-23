/**
 * The `System` class contains several useful class fields and methods.
 */
public class System {

  /**
   * The "standard" input stream.
   */
  public static final InputStream in;

  /**
   * The "standard" output stream.
   */
  public static final PrintStream out;

  /**
   * The "standard" error output stream.
   */
  public static final PrintStream err;

  /**
   * Reassigns the "standard" input stream.
   * @param in the new standard input stream.
   */
  public static void setIn(InputStream in);

  /**
   * Reassigns the "standard" output stream.
   * @param out the new standard output stream
   */
  public static void setOut(PrintStream out);

  /**
   * Reassigns the "standard" error output stream.
   * @param err the new standard error output stream.
   */
  public static void setErr(PrintStream err);

  /**
   * Returns the unique `Console` object associated with the current Java virtual machine, if any.
   * @return The system console, if any, otherwise `null`.
   */
  public static Console console();

  /**
   * Returns the channel inherited from the entity that created this Java virtual machine.
   * @return The inherited channel, if any, otherwise `null`.
   * @throws IOException If an I/O error occurs
   */
  public static Channel inheritedChannel();

  /**
   * Throws `UnsupportedOperationException`.
   * @param sm ignored
   * @throws UnsupportedOperationException always
   */
  public static void setSecurityManager(SecurityManager sm);

  /**
   * Returns `null`.
   * @return `null`
   */
  public static SecurityManager getSecurityManager();

  /**
   * Returns the current time in milliseconds.
   * @return the difference, measured in milliseconds, between the current time and midnight, January 1, 1970 UTC.
   */
  public static long currentTimeMillis();

  /**
   * Returns the current value of the running Java Virtual Machine's high-resolution time source, in nanoseconds.
   * @return the current value of the running Java Virtual Machine's high-resolution time source, in nanoseconds
   */
  public static long nanoTime();

  /**
   * Copies an array from the specified source array, beginning at the specified position, to the specified position of the destination array.
   * @param src the source array.
   * @param srcPos starting position in the source array.
   * @param dest the destination array.
   * @param destPos starting position in the destination data.
   * @param length the number of array elements to be copied.
   * @throws IndexOutOfBoundsException if copying would cause access of data outside array bounds.
   * @throws ArrayStoreException if an element in the `src` array could not be stored into the `dest` array because of a type mismatch.
   * @throws NullPointerException if either `src` or `dest` is `null`.
   */
  public static void arraycopy(Object src, int srcPos, Object dest, int destPos, int length);

  /**
   * Returns the same hash code for the given object as would be returned by the default method hashCode(), whether or not the given object's class overrides hashCode().
   * @param x object for which the hashCode is to be calculated
   * @return the hashCode
   */
  public static int identityHashCode(Object x);

  /**
   * Determines the current system properties.
   * @return the system properties
   */
  public static Properties getProperties();

  /**
   * Returns the system-dependent line separator string.
   * @return the system-dependent line separator string
   */
  public static String lineSeparator();

  /**
   * Sets the system properties to the `Properties` argument.
   * @param props the new system properties.
   */
  public static void setProperties(Properties props);

  /**
   * Gets the system property indicated by the specified key.
   * @param key the name of the system property.
   * @return the string value of the system property, or `null` if there is no property with that key.
   * @throws NullPointerException if `key` is `null`.
   * @throws IllegalArgumentException if `key` is empty.
   */
  public static String getProperty(String key);

  /**
   * Gets the system property indicated by the specified key.
   * @param key the name of the system property.
   * @param def a default value.
   * @return the string value of the system property, or the default value if there is no property with that key.
   * @throws NullPointerException if `key` is `null`.
   * @throws IllegalArgumentException if `key` is empty.
   */
  public static String getProperty(String key, String def);

  /**
   * Sets the system property indicated by the specified key.
   * @param key the name of the system property.
   * @param value the value of the system property.
   * @return the previous value of the system property, or `null` if it did not have one.
   * @throws NullPointerException if `key` or `value` is `null`.
   * @throws IllegalArgumentException if `key` is empty.
   */
  public static String setProperty(String key, String value);

  /**
   * Removes the system property indicated by the specified key.
   * @param key the name of the system property to be removed.
   * @return the previous string value of the system property, or `null` if there was no property with that key.
   * @throws NullPointerException if `key` is `null`.
   * @throws IllegalArgumentException if `key` is empty.
   */
  public static String clearProperty(String key);

  /**
   * Gets the value of the specified environment variable.
   * @param name the name of the environment variable
   * @return the string value of the variable, or `null` if the variable is not defined in the system environment
   * @throws NullPointerException if `name` is `null`
   */
  public static String getenv(String name);

  /**
   * Returns an unmodifiable string map view of the current system environment.
   * @return the environment as a map of variable names to values
   */
  public static Map<String, String> getenv();

  /**
   * Returns an instance of `Logger` for the caller's use.
   * @param name the name of the logger.
   * @return an instance of `Logger` that can be used by the calling class.
   * @throws NullPointerException if `name` is `null`.
   * @throws IllegalCallerException if there is no Java caller frame on the stack.
   */
  public static Logger getLogger(String name);

  /**
   * Returns a localizable instance of `Logger` for the caller's use.
   * @param name the name of the logger.
   * @param bundle a resource bundle.
   * @return an instance of `Logger` which will use the provided resource bundle for message localization.
   * @throws NullPointerException if `name` is `null` or `bundle` is `null`.
   * @throws IllegalCallerException if there is no Java caller frame on the stack.
   */
  public static Logger getLogger(String name, ResourceBundle bundle);

  /**
   * Initiates the `shutdown sequence` of the Java Virtual Machine.
   * @param status exit status.
   */
  public static void exit(int status);

  /**
   * Runs the garbage collector in the Java Virtual Machine.
   */
  public static void gc();

  /**
   * Runs the finalization methods of any objects pending finalization.
   */
  public static void runFinalization();

  /**
   * Loads the native library specified by the filename argument.
   * @param filename the file to load.
   * @throws UnsatisfiedLinkError if either the filename is not an absolute path name, the native library is not statically linked with the VM, or the library cannot be mapped to a native library image by the host system.
   * @throws NullPointerException if `filename` is `null`
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled.
   */
  public static void load(String filename);

  /**
   * Loads the native library specified by the `libname` argument.
   * @param libname the name of the library.
   * @throws UnsatisfiedLinkError if either the libname argument contains a file path, the native library is not statically linked with the VM, or the library cannot be mapped to a native library image by the host system.
   * @throws NullPointerException if `libname` is `null`
   * @throws IllegalCallerException if the caller is in a module that does not have native access enabled.
   */
  public static void loadLibrary(String libname);

  /**
   * Maps a library name into a platform-specific string representing a native library.
   * @param libname the name of the library.
   * @return a platform-dependent native library name.
   * @throws NullPointerException if `libname` is `null`
   */
  public static String mapLibraryName(String libname);
}
