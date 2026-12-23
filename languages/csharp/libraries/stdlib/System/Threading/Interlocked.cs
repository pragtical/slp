using System.Threading;

/// <summary>Provides atomic operations for variables that are shared by multiple threads.</summary>
public class Interlocked {

  /// <summary>Adds two 32-bit integers and replaces the first integer with the sum, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be added. The sum of the two values is stored in `location1`.</param>
  /// <param name="value">The value to be added to the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The new value that was stored at `location1` by this operation.</returns>
  public static int Add(ref int location1, int value);

  /// <summary>Adds two 64-bit integers and replaces the first integer with the sum, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be added. The sum of the two values is stored in `location1`.</param>
  /// <param name="value">The value to be added to the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The new value that was stored at `location1` by this operation.</returns>
  public static long Add(ref long location1, long value);

  /// <summary>Adds two 32-bit unsigned integers and replaces the first integer with the sum, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be added. The sum of the two values is stored in `location1`.</param>
  /// <param name="value">The value to be added to the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The new value that was stored at `location1` by this operation.</returns>
  public static uint Add(ref uint location1, uint value);

  /// <summary>Adds two 64-bit unsigned integers and replaces the first integer with the sum, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be added. The sum of the two values is stored in `location1`.</param>
  /// <param name="value">The value to be added to the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The new value that was stored at `location1` by this operation.</returns>
  public static ulong Add(ref ulong location1, ulong value);

  /// <summary>Bitwise "ands" two 32-bit signed integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static int And(ref int location1, int value);

  /// <summary>Bitwise "ands" two 64-bit signed integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static long And(ref long location1, long value);

  /// <summary>Bitwise "ands" two 32-bit unsigned integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static uint And(ref uint location1, uint value);

  /// <summary>Bitwise "ands" two 64-bit unsigned integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static ulong And(ref ulong location1, ulong value);

  /// <summary>Call `Interlocked.And(location1, value)` to obtain a `T` value.</summary>
  public static T And<T>(ref T location1, T value);

  /// <summary>Compares two double-precision floating point numbers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static double CompareExchange(ref double location1, double value, double comparand);

  /// <summary>Compares two 8-bit unsigned integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static byte CompareExchange(ref byte location1, byte value, byte comparand);

  /// <summary>Compares two 8-bit signed integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static sbyte CompareExchange(ref sbyte location1, sbyte value, sbyte comparand);

  /// <summary>Compares two 16-bit unsigned integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static short CompareExchange(ref short location1, short value, short comparand);

  /// <summary>Compares two 16-bit signed integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static ushort CompareExchange(ref ushort location1, ushort value, ushort comparand);

  /// <summary>Compares two 32-bit signed integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static int CompareExchange(ref int location1, int value, int comparand);

  /// <summary>Compares two 64-bit signed integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static long CompareExchange(ref long location1, long value, long comparand);

  /// <summary>Compares two native-sized signed integers for equality and, if they are equal, replaces the first one, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with the value of `comparand` and possibly replaced by `value`.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static IntPtr CompareExchange(ref IntPtr location1, IntPtr value, IntPtr comparand);

  /// <summary>Compares two native-sized unsigned integers for equality and, if they are equal, replaces the first one, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with the value of `comparand` and possibly replaced by `value`.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static UIntPtr CompareExchange(ref UIntPtr location1, UIntPtr value, UIntPtr comparand);

  /// <summary>Compares two objects for reference equality and, if they are equal, replaces the first object, as an atomic operation.</summary>
  /// <param name="location1">The destination object that is compared by reference with `comparand` and possibly replaced.</param>
  /// <param name="value">The object that replaces the destination object if the reference comparison results in equality.</param>
  /// <param name="comparand">The object that is compared by reference to the object at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static object CompareExchange(ref object location1, object value, object comparand);

  /// <summary>Compares two single-precision floating point numbers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static float CompareExchange(ref float location1, float value, float comparand);

  /// <summary>Compares two 32-bit unsigned integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static uint CompareExchange(ref uint location1, uint value, uint comparand);

  /// <summary>Compares two 64-bit unsigned integers for equality and, if they are equal, replaces the first value, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static ulong CompareExchange(ref ulong location1, ulong value, ulong comparand);

  /// <summary>Compares two instances of the specified type `T` for reference equality and, if they're equal, replaces the first one, as an atomic operation.</summary>
  /// <param name="location1">The destination, whose value is compared by reference with `comparand` and possibly replaced. This is a reference parameter (`ref` in C#, `ByRef` in Visual Basic).</param>
  /// <param name="value">The value that replaces the destination value if the comparison by reference results in equality.</param>
  /// <param name="comparand">The value that is compared by reference to the value at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a null pointer.</exception>
  /// <exception cref="T:System.NotSupportedException">An unsupported `T` is specified. On .NET 8 and earlier versions, `T` must be a reference type. On .NET 9 and later versions, `T` must be a reference, primitive, or enum type.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static T CompareExchange<T>(ref T location1, T value, T comparand);

  /// <summary>Decrements a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be decremented.</param>
  /// <exception cref="T:System.ArgumentNullException">The address of `location` is a `null` pointer.</exception>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the decrement operation finished.</returns>
  public static int Decrement(ref int location);

  /// <summary>Decrements the specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be decremented.</param>
  /// <exception cref="T:System.ArgumentNullException">The address of `location` is a `null` pointer.</exception>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the decrement operation finished.</returns>
  public static long Decrement(ref long location);

  /// <summary>Decrements a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be decremented.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the decrement operation finished.</returns>
  public static uint Decrement(ref uint location);

  /// <summary>Decrements a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be decremented.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the decrement operation finished.</returns>
  public static ulong Decrement(ref ulong location);

  /// <summary>Sets a double-precision floating point number to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static double Exchange(ref double location1, double value);

  /// <summary>Sets a 8-bit unsigned integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of location1 is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static byte Exchange(ref byte location1, byte value);

  /// <summary>Sets a 8-bit signed integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of location1 is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static sbyte Exchange(ref sbyte location1, sbyte value);

  /// <summary>Sets a 16-bit unsigned integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of location1 is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static short Exchange(ref short location1, short value);

  /// <summary>Sets a 16-bit signed integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of location1 is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static ushort Exchange(ref ushort location1, ushort value);

  /// <summary>Sets a 32-bit signed integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.ArgumentNullException">The address of `location1` is a `null` pointer.</exception>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static int Exchange(ref int location1, int value);

  /// <summary>Sets a 64-bit signed integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static long Exchange(ref long location1, long value);

  /// <summary>Sets a native-sized signed integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static IntPtr Exchange(ref IntPtr location1, IntPtr value);

  /// <summary>Sets a native-sized unsigned integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static UIntPtr Exchange(ref UIntPtr location1, UIntPtr value);

  /// <summary>Sets an object to a specified value and returns a reference to the original object, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.ArgumentNullException">The address of `location1` is a `null` pointer.</exception>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static object Exchange(ref object location1, object value);

  /// <summary>Sets a single-precision floating point number to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static float Exchange(ref float location1, float value);

  /// <summary>Sets a 32-bit unsigned integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static uint Exchange(ref uint location1, uint value);

  /// <summary>Sets a 64-bit unsigned integer to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value.</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static ulong Exchange(ref ulong location1, ulong value);

  /// <summary>Sets a variable of the specified type `T` to a specified value and returns the original value, as an atomic operation.</summary>
  /// <param name="location1">The variable to set to the specified value. This is a reference parameter (`ref` in C#, `ByRef` in Visual Basic).</param>
  /// <param name="value">The value to which the `location1` parameter is set.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <exception cref="T:System.NotSupportedException">An unsupported `T` is specified. On .NET 8 and earlier versions, `T` must be a reference type. On .NET 9 and later versions, `T` must be a reference, primitive, or enum type.</exception>
  /// <returns>The original value of `location1`.</returns>
  public static T Exchange<T>(ref T location1, T value);

  /// <summary>Increments a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be incremented.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the increment operation finished.</returns>
  public static int Increment(ref int location);

  /// <summary>Increments a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be incremented.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the increment operation finished.</returns>
  public static long Increment(ref long location);

  /// <summary>Increments a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be incremented.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the increment operation finished.</returns>
  public static uint Increment(ref uint location);

  /// <summary>Increments a specified variable and stores the result, as an atomic operation.</summary>
  /// <param name="location">The variable whose value is to be incremented.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location` is a `null` pointer.</exception>
  /// <returns>The value of the variable immediately after the increment operation finished.</returns>
  public static ulong Increment(ref ulong location);

  /// <summary>Synchronizes memory access as follows: The processor that executes the current thread cannot reorder instructions in such a way that memory accesses before the call to `System.Threading.Interlocked.MemoryBarrier` execute after memory accesses that follow the call to `System.Threading.Interlocked.MemoryBarrier`.</summary>
  public static void MemoryBarrier();

  /// <summary>Provides a process-wide memory barrier that ensures that reads and writes from any CPU cannot move across the barrier.</summary>
  public static void MemoryBarrierProcessWide();

  /// <summary>Bitwise "ors" two 32-bit signed integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static int Or(ref int location1, int value);

  /// <summary>Bitwise "ors" two 64-bit signed integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static long Or(ref long location1, long value);

  /// <summary>Bitwise "ors" two 32-bit unsigned integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static uint Or(ref uint location1, uint value);

  /// <summary>Bitwise "ors" two 64-bit unsigned integers and replaces the first integer with the result, as an atomic operation.</summary>
  /// <param name="location1">A variable containing the first value to be combined. The result is stored in `location1`.</param>
  /// <param name="value">The value to be combined with the integer at `location1`.</param>
  /// <exception cref="T:System.NullReferenceException">The address of `location1` is a `null` pointer.</exception>
  /// <returns>The original value in `location1`.</returns>
  public static ulong Or(ref ulong location1, ulong value);

  /// <summary>Call `Interlocked.Or(location1, value)` to obtain a `T` value.</summary>
  public static T Or<T>(ref T location1, T value);

  /// <summary>Returns a 64-bit value, loaded as an atomic operation.</summary>
  /// <param name="location">The 64-bit value to be loaded.</param>
  /// <returns>The loaded value.</returns>
  public static long Read(in long location);

  /// <summary>Returns a 64-bit unsigned value, loaded as an atomic operation.</summary>
  /// <param name="location">The 64-bit value to be loaded.</param>
  /// <returns>The loaded value.</returns>
  public static ulong Read(in ulong location);
}
