import java.util.BitSet;

/**
 * This class implements a vector of bits that grows as needed.
 */
public class BitSet extends Cloneable, Serializable {

  /**
   * Creates a new bit set.
   */
  public BitSet();

  /**
   * Creates a bit set whose initial size is large enough to explicitly represent bits with indices in the range `0` through `nbits-1`.
   * @param nbits the initial size of the bit set
   * @throws NegativeArraySizeException if the specified initial size is negative
   */
  public BitSet(int nbits);

  /**
   * Returns a new bit set containing all the bits in the given long array.
   * @param longs a long array containing a little-endian representation of a sequence of bits to be used as the initial bits of the new bit set
   * @return a `BitSet` containing all the bits in the long array
   */
  public static BitSet valueOf(long[] longs);

  /**
   * Returns a new bit set containing all the bits in the given long buffer between its position and limit.
   * @param lb a long buffer containing a little-endian representation of a sequence of bits between its position and limit, to be used as the initial bits of the new bit set
   * @return a `BitSet` containing all the bits in the buffer in the specified range
   */
  public static BitSet valueOf(LongBuffer lb);

  /**
   * Returns a new bit set containing all the bits in the given byte array.
   * @param bytes a byte array containing a little-endian representation of a sequence of bits to be used as the initial bits of the new bit set
   * @return a `BitSet` containing all the bits in the byte array
   */
  public static BitSet valueOf(byte[] bytes);

  /**
   * Returns a new bit set containing all the bits in the given byte buffer between its position and limit.
   * @param bb a byte buffer containing a little-endian representation of a sequence of bits between its position and limit, to be used as the initial bits of the new bit set
   * @return a `BitSet` containing all the bits in the buffer in the specified range
   */
  public static BitSet valueOf(ByteBuffer bb);

  /**
   * Returns a new byte array containing all the bits in this bit set.
   * @return a byte array containing a little-endian representation of all the bits in this bit set
   */
  public byte[] toByteArray();

  /**
   * Returns a new long array containing all the bits in this bit set.
   * @return a long array containing a little-endian representation of all the bits in this bit set
   */
  public long[] toLongArray();

  /**
   * Sets the bit at the specified index to the complement of its current value.
   * @param bitIndex the index of the bit to flip
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public void flip(int bitIndex);

  /**
   * Sets each bit from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to the complement of its current value.
   * @param fromIndex index of the first bit to flip
   * @param toIndex index after the last bit to flip
   * @throws IndexOutOfBoundsException if `fromIndex` is negative, or `toIndex` is negative, or `fromIndex` is larger than `toIndex`
   */
  public void flip(int fromIndex, int toIndex);

  /**
   * Sets the bit at the specified index to `true`.
   * @param bitIndex a bit index
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public void set(int bitIndex);

  /**
   * Sets the bit at the specified index to the specified value.
   * @param bitIndex a bit index
   * @param value a boolean value to set
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public void set(int bitIndex, boolean value);

  /**
   * Sets the bits from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to `true`.
   * @param fromIndex index of the first bit to be set
   * @param toIndex index after the last bit to be set
   * @throws IndexOutOfBoundsException if `fromIndex` is negative, or `toIndex` is negative, or `fromIndex` is larger than `toIndex`
   */
  public void set(int fromIndex, int toIndex);

  /**
   * Sets the bits from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to the specified value.
   * @param fromIndex index of the first bit to be set
   * @param toIndex index after the last bit to be set
   * @param value value to set the selected bits to
   * @throws IndexOutOfBoundsException if `fromIndex` is negative, or `toIndex` is negative, or `fromIndex` is larger than `toIndex`
   */
  public void set(int fromIndex, int toIndex, boolean value);

  /**
   * Sets the bit specified by the index to `false`.
   * @param bitIndex the index of the bit to be cleared
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public void clear(int bitIndex);

  /**
   * Sets the bits from the specified `fromIndex` (inclusive) to the specified `toIndex` (exclusive) to `false`.
   * @param fromIndex index of the first bit to be cleared
   * @param toIndex index after the last bit to be cleared
   * @throws IndexOutOfBoundsException if `fromIndex` is negative, or `toIndex` is negative, or `fromIndex` is larger than `toIndex`
   */
  public void clear(int fromIndex, int toIndex);

  /**
   * Sets all of the bits in this BitSet to `false`.
   */
  public void clear();

  /**
   * Returns the value of the bit with the specified index.
   * @param bitIndex the bit index
   * @return the value of the bit with the specified index
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public boolean get(int bitIndex);

  /**
   * Returns a new `BitSet` composed of bits from this `BitSet` from `fromIndex` (inclusive) to `toIndex` (exclusive).
   * @param fromIndex index of the first bit to include
   * @param toIndex index after the last bit to include
   * @return a new `BitSet` from a range of this `BitSet`
   * @throws IndexOutOfBoundsException if `fromIndex` is negative, or `toIndex` is negative, or `fromIndex` is larger than `toIndex`
   */
  public BitSet get(int fromIndex, int toIndex);

  /**
   * Returns the index of the first bit that is set to `true` that occurs on or after the specified starting index.
   * @param fromIndex the index to start checking from (inclusive)
   * @return the index of the next set bit, or `-1` if there is no such bit
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public int nextSetBit(int fromIndex);

  /**
   * Returns the index of the first bit that is set to `false` that occurs on or after the specified starting index.
   * @param fromIndex the index to start checking from (inclusive)
   * @return the index of the next clear bit
   * @throws IndexOutOfBoundsException if the specified index is negative
   */
  public int nextClearBit(int fromIndex);

  /**
   * Returns the index of the nearest bit that is set to `true` that occurs on or before the specified starting index.
   * @param fromIndex the index to start checking from (inclusive)
   * @return the index of the previous set bit, or `-1` if there is no such bit
   * @throws IndexOutOfBoundsException if the specified index is less than `-1`
   */
  public int previousSetBit(int fromIndex);

  /**
   * Returns the index of the nearest bit that is set to `false` that occurs on or before the specified starting index.
   * @param fromIndex the index to start checking from (inclusive)
   * @return the index of the previous clear bit, or `-1` if there is no such bit
   * @throws IndexOutOfBoundsException if the specified index is less than `-1`
   */
  public int previousClearBit(int fromIndex);

  /**
   * Returns the "logical size" of this `BitSet`: the index of the highest set bit in the `BitSet` plus one.
   * @return the logical size of this `BitSet`
   */
  public int length();

  /**
   * Returns true if this `BitSet` contains no bits that are set to `true`.
   * @return boolean indicating whether this `BitSet` is empty
   */
  public boolean isEmpty();

  /**
   * Returns true if the specified `BitSet` has any bits set to `true` that are also set to `true` in this `BitSet`.
   * @param set `BitSet` to intersect with
   * @return boolean indicating whether this `BitSet` intersects the specified `BitSet`
   */
  public boolean intersects(BitSet set);

  /**
   * Returns the number of bits set to `true` in this `BitSet`.
   * @return the number of bits set to `true` in this `BitSet`
   */
  public int cardinality();

  /**
   * Performs a logical AND of this target bit set with the argument bit set.
   * @param set a bit set
   */
  public void and(BitSet set);

  /**
   * Performs a logical OR of this bit set with the bit set argument.
   * @param set a bit set
   */
  public void or(BitSet set);

  /**
   * Performs a logical XOR of this bit set with the bit set argument.
   * @param set a bit set
   */
  public void xor(BitSet set);

  /**
   * Clears all of the bits in this `BitSet` whose corresponding bit is set in the specified `BitSet`.
   * @param set the `BitSet` with which to mask this `BitSet`
   */
  public void andNot(BitSet set);

  /**
   * Returns the hash code value for this bit set.
   */
  public int hashCode();

  /**
   * Returns the number of bits of space actually in use by this `BitSet` to represent bit values.
   * @return the number of bits currently in this bit set
   */
  public int size();

  /**
   * Compares this bit set against the specified object.
   * @param obj the object to compare with
   * @return `true` if the objects are the same; `false` otherwise
   */
  public boolean equals(Object obj);

  /**
   * Cloning this `BitSet` produces a new `BitSet` that is equal to it.
   * @return a clone of this bit set
   */
  public Object clone();

  /**
   * Returns a string representation of this bit set.
   * @return a string representation of this bit set
   */
  public String toString();

  /**
   * Returns a stream of indices for which this `BitSet` contains a bit in the set state.
   * @return a stream of integers representing set indices
   */
  public IntStream stream();
}
