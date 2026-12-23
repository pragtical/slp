import java.lang.runtime.ExactConversionsSupport;

/**
 * A testing conversion of a value is exact if it yields a result without loss of information or throwing an exception.
 */
public class ExactConversionsSupport {

  /**
   * Exactness method from int to byte
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isIntToByteExact(int n);

  /**
   * Exactness method from int to short
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isIntToShortExact(int n);

  /**
   * Exactness method from int to char
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isIntToCharExact(int n);

  /**
   * Exactness method from int to float
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isIntToFloatExact(int n);

  /**
   * Exactness method from long to byte
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isLongToByteExact(long n);

  /**
   * Exactness method from long to short
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isLongToShortExact(long n);

  /**
   * Exactness method from long to char
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isLongToCharExact(long n);

  /**
   * Exactness method from long to int
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isLongToIntExact(long n);

  /**
   * Exactness method from long to float
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isLongToFloatExact(long n);

  /**
   * Exactness method from long to double
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isLongToDoubleExact(long n);

  /**
   * Exactness method from float to byte
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isFloatToByteExact(float n);

  /**
   * Exactness method from float to short
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isFloatToShortExact(float n);

  /**
   * Exactness method from float to char
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isFloatToCharExact(float n);

  /**
   * Exactness method from float to int
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isFloatToIntExact(float n);

  /**
   * Exactness method from float to long
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isFloatToLongExact(float n);

  /**
   * Exactness method from double to byte
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isDoubleToByteExact(double n);

  /**
   * Exactness method from double to short
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isDoubleToShortExact(double n);

  /**
   * Exactness method from double to char
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isDoubleToCharExact(double n);

  /**
   * Exactness method from double to int
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isDoubleToIntExact(double n);

  /**
   * Exactness method from double to long
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isDoubleToLongExact(double n);

  /**
   * Exactness method from double to float
   * @param n value
   * @return true if and only if the passed value can be converted exactly to the target type
   */
  public static boolean isDoubleToFloatExact(double n);
}
