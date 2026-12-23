import java.lang.reflect.Array;

/**
 * The `Array` class provides static methods to dynamically create and access Java arrays.
 */
public class Array {

  /**
   * Creates a new array with the specified component type and length.
   * @param componentType the `Class` object representing the component type of the new array
   * @param length the length of the new array
   * @return the new array
   * @throws NullPointerException if the specified `componentType` parameter is null
   * @throws IllegalArgumentException if componentType is `Void#TYPE` or if the number of dimensions of the requested array instance exceed 255.
   * @throws NegativeArraySizeException if the specified `length` is negative
   */
  public static Object newInstance(Class<?> componentType, int length);

  /**
   * Creates a new array with the specified component type and dimensions.
   * @param componentType the `Class` object representing the component type of the new array
   * @param dimensions an array of `int` representing the dimensions of the new array
   * @return the new array
   * @throws NullPointerException if any of the specified `componentType` or `dimensions` arguments is null
   * @throws IllegalArgumentException if the specified `dimensions` argument is a zero-dimensional array, if componentType is `Void#TYPE`, or if the number of dimensions of the requested array instance exceed 255.
   * @throws NegativeArraySizeException if any of the components in the specified `dimensions` argument is negative.
   */
  public static Object newInstance(Class<?> componentType, int... dimensions);

  /**
   * Returns the length of the specified array object, as an `int`.
   * @param array the array
   * @return the length of the array
   * @throws NullPointerException if `array` is `null`
   * @throws IllegalArgumentException if `array` is not an array
   */
  public static int getLength(Object array);

  /**
   * Returns the value of the indexed component in the specified array object.
   * @param array the array
   * @param index the index
   * @return the (possibly wrapped) value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static Object get(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `boolean`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static boolean getBoolean(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `byte`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static byte getByte(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `char`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static char getChar(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `short`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static short getShort(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as an `int`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static int getInt(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `long`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static long getLong(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `float`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static float getFloat(Object array, int index);

  /**
   * Returns the value of the indexed component in the specified array object, as a `double`.
   * @param array the array
   * @param index the index
   * @return the value of the indexed component in the specified array
   * @throws NullPointerException If the specified object is null
   * @throws IllegalArgumentException If the specified object is not an array, or if the indexed element cannot be converted to the return type by an identity or widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static double getDouble(Object array, int index);

  /**
   * Sets the value of the indexed component of the specified array object to the specified new value.
   * @param array the array
   * @param index the index into the array
   * @param value the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the array component type is primitive and an unwrapping conversion fails
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void set(Object array, int index, Object value);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `boolean` value.
   * @param array the array
   * @param index the index into the array
   * @param z the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setBoolean(Object array, int index, boolean z);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `byte` value.
   * @param array the array
   * @param index the index into the array
   * @param b the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setByte(Object array, int index, byte b);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `char` value.
   * @param array the array
   * @param index the index into the array
   * @param c the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setChar(Object array, int index, char c);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `short` value.
   * @param array the array
   * @param index the index into the array
   * @param s the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setShort(Object array, int index, short s);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `int` value.
   * @param array the array
   * @param index the index into the array
   * @param i the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setInt(Object array, int index, int i);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `long` value.
   * @param array the array
   * @param index the index into the array
   * @param l the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setLong(Object array, int index, long l);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `float` value.
   * @param array the array
   * @param index the index into the array
   * @param f the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setFloat(Object array, int index, float f);

  /**
   * Sets the value of the indexed component of the specified array object to the specified `double` value.
   * @param array the array
   * @param index the index into the array
   * @param d the new value of the indexed component
   * @throws NullPointerException If the specified object argument is null
   * @throws IllegalArgumentException If the specified object argument is not an array, or if the specified value cannot be converted to the underlying array's component type by an identity or a primitive widening conversion
   * @throws ArrayIndexOutOfBoundsException If the specified `index` argument is negative, or if it is greater than or equal to the length of the specified array
   */
  public static void setDouble(Object array, int index, double d);
}
