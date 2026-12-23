import java.security.Provider;

/**
 * This class represents a "provider" for the Java Security API, where a provider implements some or all parts of Java Security.
 */
public class Provider extends Properties {

  /**
   * Apply the supplied configuration argument to this `Provider` instance and return the configured `Provider`.
   * @param configArg the configuration information for configuring this provider.
   * @throws UnsupportedOperationException if a configuration argument is not supported.
   * @throws NullPointerException if the supplied configuration argument is `null`.
   * @throws InvalidParameterException if the supplied configuration argument is invalid.
   * @return a `Provider` configured with the supplied configuration argument.
   */
  public Provider configure(String configArg);

  /**
   * Check if this `Provider` instance has been configured.
   * @return `true` if no further configuration is needed, `false` otherwise.
   */
  public boolean isConfigured();

  /**
   * Returns the name of this `Provider`.
   * @return the name of this `Provider`.
   */
  public String getName();

  /**
   * Returns the version number for this `Provider`.
   * @return the version number for this `Provider`.
   */
  public double getVersion();

  /**
   * Returns the version string for this `Provider`.
   * @return the version string for this `Provider`.
   */
  public String getVersionStr();

  /**
   * Returns a human-readable description of the `Provider` and its services.
   * @return a description of the `Provider` and its services.
   */
  public String getInfo();

  /**
   * Returns a string with the name and the version string of this `Provider`.
   * @return the string with the name and the version string for this `Provider`.
   */
  public String toString();

  /**
   * Clears this `Provider` so that it no longer contains the properties used to look up facilities implemented by the `Provider`.
   */
  public void clear();

  /**
   * Reads a property list (key and element pairs) from the input stream.
   * @param inStream the input stream.
   * @throws IOException if an error occurred when reading from the input stream.
   */
  public void load(InputStream inStream);

  /**
   * Copies all the mappings from the specified Map to this `Provider`.
   */
  public void putAll(Map<?, ?> t);

  /**
   * Returns an unmodifiable Set view of the property entries contained in this `Provider`.
   */
  public Set<Map.Entry<Object, Object>> entrySet();

  /**
   * Returns an unmodifiable Set view of the property keys contained in this `Provider`.
   */
  public Set<Object> keySet();

  /**
   * Returns an unmodifiable Collection view of the property values contained in this `Provider`.
   */
  public Collection<Object> values();

  /**
   * Sets the `key` property to have the specified `value`.
   */
  public Object put(Object key, Object value);

  /**
   * If the specified key is not already associated with a value (or is mapped to `null`) associates it with the given value and returns `null`, else returns the current value.
   */
  public Object putIfAbsent(Object key, Object value);

  /**
   * Removes the `key` property (and its corresponding `value`).
   */
  public Object remove(Object key);

  /**
   * Removes the entry for the specified key only if it is currently mapped to the specified value.
   */
  public boolean remove(Object key, Object value);

  /**
   * Replaces the entry for the specified key only if currently mapped to the specified value.
   */
  public boolean replace(Object key, Object oldValue, Object newValue);

  /**
   * Replaces the entry for the specified key only if it is currently mapped to some value.
   */
  public Object replace(Object key, Object value);

  /**
   * Replaces each entry's value with the result of invoking the given function on that entry, in the order entries are returned by an entry set iterator, until all entries have been processed or the function throws an exception.
   */
  public void replaceAll(BiFunction<? super Object, ? super Object, ? extends Object> function);

  /**
   * Attempts to compute a mapping for the specified key and its current mapped value (or `null` if there is no current mapping).
   */
  public Object compute(Object key, BiFunction<? super Object, ? super Object, ? extends Object> remappingFunction);

  /**
   * If the specified key is not already associated with a value (or is mapped to `null`), attempts to compute its value using the given mapping function and enters it into this map unless `null`.
   */
  public Object computeIfAbsent(Object key, Function<? super Object, ? extends Object> mappingFunction);

  /**
   * If the value for the specified key is present and non-null, attempts to compute a new mapping given the key and its current mapped value.
   */
  public Object computeIfPresent(Object key, BiFunction<? super Object, ? super Object, ? extends Object> remappingFunction);

  /**
   * If the specified key is not already associated with a value or is associated with `null`, associates it with the given value.
   */
  public Object merge(Object key, Object value, BiFunction<? super Object, ? super Object, ? extends Object> remappingFunction);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   * @param key the key whose associated value is to be returned
   * @return the value to which the specified key is mapped, or `null` if this map contains no mapping for the key
   * @throws NullPointerException if the specified key is null
   */
  public Object get(Object key);

  /**
   * Return the mapping for `key`, or `defaultValue` if no mapping exists. This does not insert a value.
   */
  public Object getOrDefault(Object key, Object defaultValue);

  /**
   * Call `action` for every key and associated value. An exception from the action ends traversal.
   */
  public void forEach(BiConsumer<? super Object, ? super Object> action);

  /**
   * Returns an enumeration of the keys in this hashtable.
   * @return an enumeration of the keys in this hashtable.
   */
  public Enumeration<Object> keys();

  /**
   * Returns an enumeration of the values in this hashtable.
   * @return an enumeration of the values in this hashtable.
   */
  public Enumeration<Object> elements();

  /**
   * Searches for the property with the specified key in this property list.
   * @param key the property key.
   * @return the value in this property list with the specified key value.
   */
  public String getProperty(String key);

  /**
   * Get the service describing this Provider's implementation of the specified type of this algorithm or alias.
   * @param type the type of `service` requested (for example, `MessageDigest`)
   * @param algorithm the case-insensitive algorithm name (or alternate alias) of the service requested (for example, `SHA-1`)
   * @return the service describing this Provider's matching service or `null` if no such service exists
   * @throws NullPointerException if type or algorithm is `null`
   */
  public Service getService(String type, String algorithm);

  /**
   * Get an unmodifiable Set of all services supported by this `Provider`.
   * @return an unmodifiable Set of all services supported by this `Provider`
   */
  public Set<Service> getServices();
}
