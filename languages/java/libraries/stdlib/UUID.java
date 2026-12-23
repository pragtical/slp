import java.util.UUID;

/**
 * A class that represents an immutable Universally Unique IDentifier (UUID).
 */
public class UUID extends Serializable, Comparable {

  /**
   * Constructs a new `UUID` using the specified data.
   * @param mostSigBits The most significant bits of the `UUID`
   * @param leastSigBits The least significant bits of the `UUID`
   */
  public UUID(long mostSigBits, long leastSigBits);

  /**
   * Static factory to retrieve a type 4 (pseudo randomly generated) UUID.
   * @return A randomly generated `UUID`
   */
  public static UUID randomUUID();

  /**
   * Static factory to retrieve a type 3 (name based) `UUID` based on the specified byte array.
   * @param name A byte array to be used to construct a `UUID`
   * @return A `UUID` generated from the specified array
   */
  public static UUID nameUUIDFromBytes(byte[] name);

  /**
   * Creates a type 7 UUID (UUIDv7) `UUID` from the given Unix Epoch timestamp.
   * @param timestamp the number of milliseconds since midnight 1 Jan 1970 UTC, leap seconds excluded.
   * @return a `UUID` constructed using the given `timestamp`
   * @throws IllegalArgumentException if the timestamp is negative or greater than `(1L << 48) - 1`
   */
  public static UUID ofEpochMillis(long timestamp);

  /**
   * Creates a `UUID` from the string standard representation as described in the `#toString` method.
   * @param name A string that specifies a `UUID`
   * @return A `UUID` with the specified value
   * @throws IllegalArgumentException If name does not conform to the string representation as described in `#toString`
   */
  public static UUID fromString(String name);

  /**
   * Returns the least significant 64 bits of this UUID's 128 bit value.
   * @return The least significant 64 bits of this UUID's 128 bit value
   */
  public long getLeastSignificantBits();

  /**
   * Returns the most significant 64 bits of this UUID's 128 bit value.
   * @return The most significant 64 bits of this UUID's 128 bit value
   */
  public long getMostSignificantBits();

  /**
   * The version number associated with this `UUID`.
   * @return The version number of this `UUID`
   */
  public int version();

  /**
   * The variant number associated with this `UUID`.
   * @return The variant number of this `UUID`
   */
  public int variant();

  /**
   * The timestamp value associated with this UUID.
   * @throws UnsupportedOperationException If this UUID is not a version 1 UUID
   * @return The timestamp of this `UUID`.
   */
  public long timestamp();

  /**
   * The clock sequence value associated with this UUID.
   * @return The clock sequence of this `UUID`
   * @throws UnsupportedOperationException If this UUID is not a version 1 UUID
   */
  public int clockSequence();

  /**
   * The node value associated with this UUID.
   * @return The node value of this `UUID`
   * @throws UnsupportedOperationException If this UUID is not a version 1 UUID
   */
  public long node();

  /**
   * Returns a `String` object representing this `UUID`.
   * @return A string representation of this `UUID`
   */
  public String toString();

  /**
   * Returns a hash code for this `UUID`.
   * @return A hash code value for this `UUID`
   */
  public int hashCode();

  /**
   * Compares this object to the specified object.
   * @param obj The object to be compared
   * @return `true` if the objects are the same; `false` otherwise
   */
  public boolean equals(Object obj);

  /**
   * Compares this UUID with the specified UUID.
   * @param val `UUID` to which this `UUID` is to be compared
   * @return -1, 0 or 1 as this `UUID` is less than, equal to, or greater than `val`
   */
  public int compareTo(UUID val);
}
