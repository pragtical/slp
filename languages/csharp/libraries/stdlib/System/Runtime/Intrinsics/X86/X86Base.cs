using System.Runtime.Intrinsics.X86;

/// <summary>Provides access to the x86 base hardware instructions via intrinsics.</summary>
public class X86Base {

  /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
  /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>void __cpuidex(int cpuInfo[4], int function_id, int subfunction_id); CPUID</summary>
  public static ValueTuple<int,int,int,int> CpuId(int functionId, int subFunctionId);

  /// <summary>unsigned _udiv64(unsigned __int64 dividend, unsigned divisor, unsigned* remainder) DIV reg/m32</summary>
  public static ValueTuple<uint,uint> DivRem(uint lower, uint upper, uint divisor);

  /// <summary>int _div64(__int64 dividend, int divisor, int* remainder) IDIV reg/m32</summary>
  public static ValueTuple<int,int> DivRem(uint lower, int upper, int divisor);

  /// <summary>IDIV reg/m</summary>
  public static ValueTuple<UIntPtr,UIntPtr> DivRem(UIntPtr lower, UIntPtr upper, UIntPtr divisor);

  /// <summary>IDIV reg/m</summary>
  public static ValueTuple<IntPtr,IntPtr> DivRem(UIntPtr lower, IntPtr upper, IntPtr divisor);

  /// <summary>void _mm_pause (void); PAUSE</summary>
  public static void Pause();

  /// <summary>Provides access to the x86 base hardware instructions, that are only available to 64-bit processes, via intrinsics.</summary>
  public class X64 {

    /// <summary>Gets a value that indicates whether the APIs in this class are supported.</summary>
    /// <returns>`true` if the APIs are supported; otherwise, `false`.</returns>
    public static bool IsSupported { get; }

    /// <summary>unsigned __int64 _udiv128(unsigned __int64 highdividend, unsigned __int64 lowdividend, unsigned __int64 divisor, unsigned __int64* remainder) DIV reg/m64</summary>
    public static ValueTuple<ulong,ulong> DivRem(ulong lower, ulong upper, ulong divisor);

    /// <summary>__int64 _div128(__int64 highdividend, __int64 lowdividend, __int64 divisor, __int64* remainder) DIV reg/m64</summary>
    public static ValueTuple<long,long> DivRem(ulong lower, long upper, long divisor);
  }
}
