using System.Threading;

/// <summary>Contains methods for performing volatile memory operations.</summary>
public class Volatile {

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static bool Read(in bool location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static byte Read(in byte location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static double Read(in double location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static short Read(in short location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static int Read(in int location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static long Read(in long location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static IntPtr Read(in IntPtr location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static sbyte Read(in sbyte location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static float Read(in float location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static ushort Read(in ushort location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static uint Read(in uint location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static ulong Read(in ulong location);

  /// <summary>Reads the value of the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The value that was read.</returns>
  public static UIntPtr Read(in UIntPtr location);

  /// <summary>Reads the object reference from the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="location">The field to read.</param>
  /// <returns>The reference to `T` that was read. This reference is the latest written by any processor in the computer, regardless of the number of processors or the state of processor cache.</returns>
  public static T Read<T>(in T location);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref bool location, bool value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref byte location, byte value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref double location, double value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref short location, short value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref int location, int value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref long location, long value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref IntPtr location, IntPtr value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref sbyte location, sbyte value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref float location, float value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref ushort location, ushort value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref uint location, uint value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref ulong location, ulong value);

  /// <summary>Writes the specified value to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the value is written.</param>
  /// <param name="value">The value to write.</param>
  public static void Write(ref UIntPtr location, UIntPtr value);

  /// <summary>Writes the specified object reference to the specified field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="location">The field where the object reference is written.</param>
  /// <param name="value">The object reference to write.</param>
  public static void Write<T>(ref T location, T value);

  /// <summary>Synchronizes memory access as follows: The processor that executes the current thread cannot reorder instructions in such a way that memory reads before the call to `System.Threading.Volatile.ReadBarrier` execute after memory accesses that follow the call to `System.Threading.Volatile.ReadBarrier`.</summary>
  public static void ReadBarrier();

  /// <summary>Synchronizes memory access as follows: The processor that executes the current thread cannot reorder instructions in such a way that memory writes after the call to `System.Threading.Volatile.WriteBarrier` execute before memory accesses that precede the call to `System.Threading.Volatile.WriteBarrier`.</summary>
  public static void WriteBarrier();
}
