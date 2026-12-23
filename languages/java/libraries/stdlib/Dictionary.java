import java.util.Dictionary;

/**
 * The `Dictionary` class is the abstract parent of any class, such as `Hashtable`, which maps keys to values.
 */
public class Dictionary {

  /**
   * Returns the number of entries (distinct keys) in this dictionary.
   * @return the number of keys in this dictionary.
   */
  public int size();

  /**
   * Tests if this dictionary maps no keys to value.
   * @return `true` if this dictionary maps no keys to values; `false` otherwise.
   */
  public boolean isEmpty();

  /**
   * Returns an enumeration of the keys in this dictionary.
   * @return an enumeration of the keys in this dictionary.
   */
  public Enumeration<K> keys();

  /**
   * Returns an enumeration of the values in this dictionary.
   * @return an enumeration of the values in this dictionary.
   */
  public Enumeration<V> elements();

  /**
   * Returns the value to which the key is mapped in this dictionary.
   * @return the value to which the key is mapped in this dictionary;
   * @param key a key in this dictionary. `null` if the key is not mapped to any value in this dictionary.
   * @throws NullPointerException if the `key` is `null`.
   */
  public V get(Object key);

  /**
   * Maps the specified `key` to the specified `value` in this dictionary.
   * @param key the hashtable key.
   * @param value the value.
   * @return the previous value to which the `key` was mapped in this dictionary, or `null` if the key did not have a previous mapping.
   * @throws NullPointerException if the `key` or `value` is `null`.
   */
  public V put(K key, V value);

  /**
   * Removes the `key` (and its corresponding `value`) from this dictionary.
   * @param key the key that needs to be removed.
   * @return the value to which the `key` had been mapped in this dictionary, or `null` if the key did not have a mapping.
   * @throws NullPointerException if `key` is `null`.
   */
  public V remove(Object key);
}
