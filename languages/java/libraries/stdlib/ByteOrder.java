import java.nio.ByteOrder;

/**
 * A typesafe enumeration for byte orders.
 */
public class ByteOrder {

  /**
   * Return the ByteOrder constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ByteOrder[] values();

  /**
   * Look up a ByteOrder constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ByteOrder valueOf(String name);

  /**
   * Constant denoting little-endian byte order.
   */
  public static final ByteOrder LITTLE_ENDIAN;

  /**
   * Constant denoting big-endian byte order.
   */
  public static final ByteOrder BIG_ENDIAN;

  /**
   * Retrieves the native byte order of the underlying platform.
   * @return The native byte order of the hardware upon which this Java virtual machine is running
   */
  public static ByteOrder nativeOrder();
}
