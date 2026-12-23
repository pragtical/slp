import java.util.Properties;

/**
 * The `Properties` class represents a persistent set of properties.
 */
public class Properties extends Hashtable {

  /**
   * Creates an empty property list with no default values.
   */
  public Properties();

  /**
   * Creates an empty property list with no default values, and with an initial size accommodating the specified number of elements without the need to dynamically resize.
   * @param initialCapacity the `Properties` will be sized to accommodate this many elements
   * @throws IllegalArgumentException if the initial capacity is less than zero.
   */
  public Properties(int initialCapacity);

  /**
   * Creates an empty property list with the specified defaults.
   * @param defaults the defaults.
   */
  public Properties(Properties defaults);

  /**
   * Calls the `Hashtable` method `put`.
   * @param key the key to be placed into this property list.
   * @param value the value corresponding to `key`.
   * @return the previous value of the specified key in this property list, or `null` if it did not have one.
   */
  public Object setProperty(String key, String value);

  /**
   * Reads a property list (key and element pairs) from the input character stream in a simple line-oriented format.
   * @param reader the input character stream.
   * @throws IOException if an error occurred when reading from the input stream.
   * @throws IllegalArgumentException if a malformed Unicode escape appears in the input.
   * @throws NullPointerException if `reader` is null.
   */
  public void load(Reader reader);

  /**
   * Reads a property list (key and element pairs) from the input byte stream.
   * @param inStream the input stream.
   * @throws IOException if an error occurred when reading from the input stream.
   * @throws IllegalArgumentException if the input stream contains a malformed Unicode escape sequence.
   * @throws NullPointerException if `inStream` is null.
   */
  public void load(InputStream inStream);

  /**
   * Calls the `store(OutputStream out, String comments)` method and suppresses IOExceptions that were thrown.
   * @param out an output stream.
   * @param comments a description of the property list.
   * @throws ClassCastException if this `Properties` object contains any keys or values that are not `Strings`.
   */
  public void save(OutputStream out, String comments);

  /**
   * Writes this property list (key and element pairs) in this `Properties` table to the output character stream in a format suitable for using the `load(Reader)` method.
   * @param writer an output character stream writer.
   * @param comments a description of the property list.
   * @throws IOException if writing this property list to the specified output stream throws an `IOException`.
   * @throws ClassCastException if this `Properties` object contains any keys or values that are not `Strings`.
   * @throws NullPointerException if `writer` is null.
   */
  public void store(Writer writer, String comments);

  /**
   * Writes this property list (key and element pairs) in this `Properties` table to the output stream in a format suitable for loading into a `Properties` table using the `load(InputStream)` method.
   * @param out an output stream.
   * @param comments a description of the property list.
   * @throws IOException if writing this property list to the specified output stream throws an `IOException`.
   * @throws ClassCastException if this `Properties` object contains any keys or values that are not `Strings`.
   * @throws NullPointerException if `out` is null.
   */
  public void store(OutputStream out, String comments);

  /**
   * Loads all of the properties represented by the XML document on the specified input stream into this properties table.
   * @param in the input stream from which to read the XML document.
   * @throws IOException if reading from the specified input stream results in an `IOException`.
   * @throws java.io.UnsupportedEncodingException if the document's encoding declaration can be read and it specifies an encoding that is not supported
   * @throws InvalidPropertiesFormatException Data on input stream does not constitute a valid XML document with the mandated document type.
   * @throws NullPointerException if `in` is null.
   */
  public void loadFromXML(InputStream in);

  /**
   * Emits an XML document representing all of the properties contained in this table.
   * @param os the output stream on which to emit the XML document.
   * @param comment a description of the property list, or `null` if no comment is desired.
   * @throws IOException if writing to the specified output stream results in an `IOException`.
   * @throws NullPointerException if `os` is null.
   * @throws ClassCastException if this `Properties` object contains any keys or values that are not `Strings`.
   */
  public void storeToXML(OutputStream os, String comment);

  /**
   * Emits an XML document representing all of the properties contained in this table, using the specified encoding.
   * @param os the output stream on which to emit the XML document.
   * @param comment a description of the property list, or `null` if no comment is desired.
   * @param encoding the name of a supported character encoding
   * @throws IOException if writing to the specified output stream results in an `IOException`.
   * @throws java.io.UnsupportedEncodingException if the encoding is not supported by the implementation.
   * @throws NullPointerException if `os` is `null`, or if `encoding` is `null`.
   * @throws ClassCastException if this `Properties` object contains any keys or values that are not `Strings`.
   */
  public void storeToXML(OutputStream os, String comment, String encoding);

  /**
   * Emits an XML document representing all of the properties contained in this table, using the specified encoding.
   * @param os the output stream on which to emit the XML document.
   * @param comment a description of the property list, or `null` if no comment is desired.
   * @param charset the charset
   * @throws IOException if writing to the specified output stream results in an `IOException`.
   * @throws NullPointerException if `os` or `charset` is `null`.
   * @throws ClassCastException if this `Properties` object contains any keys or values that are not `Strings`.
   */
  public void storeToXML(OutputStream os, String comment, Charset charset);

  /**
   * Searches for the property with the specified key in this property list.
   * @param key the property key.
   * @return the value in this property list with the specified key value.
   */
  public String getProperty(String key);

  /**
   * Searches for the property with the specified key in this property list.
   * @param key the hashtable key.
   * @param defaultValue a default value.
   * @return the value in this property list with the specified key value.
   */
  public String getProperty(String key, String defaultValue);

  /**
   * Returns an enumeration of all the keys in this property list, including distinct keys in the default property list if a key of the same name has not already been found from the main properties list.
   * @return an enumeration of all the keys in this property list, including the keys in the default property list.
   * @throws ClassCastException if any key in this property list is not a string.
   */
  public Enumeration<?> propertyNames();

  /**
   * Returns an unmodifiable set of keys from this property list where the key and its corresponding value are strings, including distinct keys in the default property list if a key of the same name has not already been found from the main properties list.
   * @return an unmodifiable set of keys in this property list where the key and its corresponding value are strings, including the keys in the default property list.
   */
  public Set<String> stringPropertyNames();

  /**
   * Prints this property list out to the specified output stream.
   * @param out an output stream.
   * @throws ClassCastException if either a key or a value in this property list is not a string.
   */
  public void list(PrintStream out);

  /**
   * Prints this property list out to the specified output stream.
   * @param out an output stream.
   * @throws ClassCastException if either a key or a value in this property list is not a string.
   */
  public void list(PrintWriter out);

  /**
   * Returns the number of keys in this hashtable.
   * @return the number of keys in this hashtable.
   */
  public int size();

  /**
   * Tests if this hashtable maps no keys to values.
   * @return `true` if this hashtable maps no keys to values; `false` otherwise.
   */
  public boolean isEmpty();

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
   * Tests if some key maps into the specified value in this hashtable.
   * @param value a value to search for
   * @return `true` if and only if some key maps to the `value` argument in this hashtable as determined by the `equals` method; `false` otherwise.
   * @throws NullPointerException if the value is `null`
   */
  public boolean contains(Object value);

  /**
   * Returns true if this hashtable maps one or more keys to this value.
   * @param value value whose presence in this hashtable is to be tested
   * @return `true` if this map maps one or more keys to the specified value
   * @throws NullPointerException if the value is `null`
   */
  public boolean containsValue(Object value);

  /**
   * Tests if the specified object is a key in this hashtable.
   * @param key possible key
   * @return `true` if and only if the specified object is a key in this hashtable, as determined by the `equals` method; `false` otherwise.
   * @throws NullPointerException if the key is `null`
   */
  public boolean containsKey(Object key);

  /**
   * Returns the value to which the specified key is mapped, or `null` if this map contains no mapping for the key.
   * @param key the key whose associated value is to be returned
   * @return the value to which the specified key is mapped, or `null` if this map contains no mapping for the key
   * @throws NullPointerException if the specified key is null
   */
  public Object get(Object key);

  /**
   * Associate `value` with `key` and return the old value or `null`. Prefer `setProperty` for string keys and values.
   */
  public Object put(Object key, Object value);

  /**
   * Removes the key (and its corresponding value) from this hashtable.
   * @param key the key that needs to be removed
   * @return the value to which the key had been mapped in this hashtable, or `null` if the key did not have a mapping
   * @throws NullPointerException if the key is `null`
   */
  public Object remove(Object key);

  /**
   * Copy mappings from `t`, overwriting duplicate keys. Use string keys and values if the properties will be saved.
   */
  public void putAll(Map<?, ?> t);

  /**
   * Clears this hashtable so that it contains no keys.
   */
  public void clear();

  /**
   * Returns a string representation of this `Hashtable` object in the form of a set of entries, enclosed in braces and separated by the ASCII characters "` , `" (comma and space).
   * @return a string representation of this hashtable
   */
  public String toString();

  /**
   * Returns a `Set` view of the keys contained in this map.
   */
  public Set<Object> keySet();

  /**
   * Returns a `Collection` view of the values contained in this map.
   */
  public Collection<Object> values();

  /**
   * Returns a `Set` view of the mappings contained in this map.
   */
  public Set<Map.Entry<Object, Object>> entrySet();

  /**
   * Compares the specified Object with this Map for equality, as per the definition in the Map interface.
   * @param o object to be compared for equality with this hashtable
   * @return true if the specified Object is equal to this Map
   */
  public boolean equals(Object o);

  /**
   * Returns the hash code value for this Map as per the definition in the Map interface.
   */
  public int hashCode();

  /**
   * Return the mapping for `key`, or `defaultValue` if no mapping exists. This does not insert a value.
   */
  public Object getOrDefault(Object key, Object defaultValue);

  /**
   * Call `action` for every key and associated value. An exception from the action ends traversal.
   */
  public void forEach(BiConsumer<? super Object, ? super Object> action);

  /**
   * Use `function` to compute a new value from each key and its current value. For persisted properties, return strings.
   */
  public void replaceAll(BiFunction<? super Object, ? super Object, ?> function);

  /**
   * Insert the value only when the key is missing. Return the existing value or `null` for a new insertion.
   */
  public Object putIfAbsent(Object key, Object value);

  /**
   * Removes the entry for the specified key only if it is currently mapped to the specified value (optional operation).
   * @param key key with which the specified value is associated
   * @param value value expected to be associated with the specified key
   * @return `true` if the value was removed
   * @throws UnsupportedOperationException if the `remove` operation is not supported by this map (`optional`)
   * @throws ClassCastException if the key or value is of an inappropriate type for this map (`optional`)
   * @throws NullPointerException if the specified key or value is null, and this map does not permit null keys or values (`optional`)
   */
  public boolean remove(Object key, Object value);

  /**
   * Replace the entry only if its current value equals `oldValue`. Return whether the replacement succeeded.
   */
  public boolean replace(Object key, Object oldValue, Object newValue);

  /**
   * Update an existing entry and return its previous value. A missing key returns `null` without an insertion.
   */
  public Object replace(Object key, Object value);

  /**
   * If `key` is missing, compute its value with `mappingFunction`. A null result leaves the key unmapped.
   */
  public Object computeIfAbsent(Object key, Function<? super Object, ?> mappingFunction);

  /**
   * Recompute an existing mapping from its key and current value. A null result removes the entry.
   */
  public Object computeIfPresent(Object key, BiFunction<? super Object, ? super Object, ?> remappingFunction);

  /**
   * Call `remappingFunction` with the key and its current value or `null`. A null result removes the entry.
   */
  public Object compute(Object key, BiFunction<? super Object, ? super Object, ?> remappingFunction);

  /**
   * Insert `value` for a missing key. Otherwise combine the two values, removing the key if the function returns `null`.
   */
  public Object merge(Object key, Object value, BiFunction<? super Object, ? super Object, ?> remappingFunction);

  /**
   * Creates a shallow copy of this hashtable.
   * @return a clone of the hashtable
   */
  public Object clone();
}
