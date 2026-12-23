import java.lang.foreign.ValueLayout;

/**
 * A layout that models values of basic data types.
 */
public interface ValueLayout extends MemoryLayout {

  /**
   * Returns the value's byte order.
   */
  public ByteOrder order();

  /**
   * Returns a value layout with the same characteristics as this layout, but with the given byte order.
   * @param order the desired byte order
   */
  public ValueLayout withOrder(ByteOrder order);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with no name}
   */
  public ValueLayout withoutName();

  /**
   * Returns the carrier associated with this value layout.
   */
  public Class<?> carrier();

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given name}
   * @param name the layout name
   */
  public ValueLayout withName(String name);

  /**
   * {@return a memory layout with the same characteristics as this layout, but with the given alignment constraint (in bytes)}
   * @param byteAlignment the layout alignment constraint, expressed in bytes
   * @throws IllegalArgumentException if `byteAlignment` is not a power of two
   */
  public ValueLayout withByteAlignment(long byteAlignment);

  /**
   * {@return a var handle which can be used to access values described by this value layout, in a given memory segment}
   */
  public VarHandle varHandle();

  /**
   * An address layout constant whose size is the same as that of a machine address (`size_t`), byte alignment set to `sizeof(size_t)`, byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final AddressLayout ADDRESS;

  /**
   * A value layout constant whose size is the same as that of a Java `byte`, byte alignment set to 1, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfByte JAVA_BYTE;

  /**
   * A value layout constant whose size is the same as that of a Java `boolean`, byte alignment set to 1, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfBoolean JAVA_BOOLEAN;

  /**
   * A value layout constant whose size is the same as that of a Java `char`, byte alignment set to 2, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfChar JAVA_CHAR;

  /**
   * A value layout constant whose size is the same as that of a Java `short`, byte alignment set to 2, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfShort JAVA_SHORT;

  /**
   * A value layout constant whose size is the same as that of a Java `int`, byte alignment set to 4, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfInt JAVA_INT;

  /**
   * A value layout constant whose size is the same as that of a Java `long`, byte alignment set to 8, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfLong JAVA_LONG;

  /**
   * A value layout constant whose size is the same as that of a Java `float`, byte alignment set to 4, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfFloat JAVA_FLOAT;

  /**
   * A value layout constant whose size is the same as that of a Java `double`, byte alignment set to 8, and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfDouble JAVA_DOUBLE;

  /**
   * An unaligned address layout constant whose size is the same as that of a machine address (`size_t`), and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final AddressLayout ADDRESS_UNALIGNED;

  /**
   * An unaligned value layout constant whose size is the same as that of a Java `char` and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfChar JAVA_CHAR_UNALIGNED;

  /**
   * An unaligned value layout constant whose size is the same as that of a Java `short` and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfShort JAVA_SHORT_UNALIGNED;

  /**
   * An unaligned value layout constant whose size is the same as that of a Java `int` and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfInt JAVA_INT_UNALIGNED;

  /**
   * An unaligned value layout constant whose size is the same as that of a Java `long` and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfLong JAVA_LONG_UNALIGNED;

  /**
   * An unaligned value layout constant whose size is the same as that of a Java `float` and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfFloat JAVA_FLOAT_UNALIGNED;

  /**
   * An unaligned value layout constant whose size is the same as that of a Java `double` and byte order set to `ByteOrder#nativeOrder()`.
   */
  public static final OfDouble JAVA_DOUBLE_UNALIGNED;
}
