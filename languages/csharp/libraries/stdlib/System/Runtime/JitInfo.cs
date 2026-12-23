using System.Runtime;

/// <summary>Provides information about the Just In Time compiler. This class cannot be inherited.</summary>
public class JitInfo {

  /// <summary>Gets the amount of time the JIT Compiler has spent compiling methods. If `currentThread` is `true`, then this value is scoped to the current thread; otherwise, this is a global value.</summary>
  /// <param name="currentThread">`true` to return a value specific to the current thread; `false` to return a global value. The default value is `false`.</param>
  /// <returns>The amount of time the JIT Compiler has spent compiling methods.</returns>
  public static TimeSpan GetCompilationTime(bool currentThread = false);

  /// <summary>Gets the number of bytes of intermediate language that have been compiled. If `currentThread` is `true`, then this value is scoped to the current thread; otherwise, this is a global value.</summary>
  /// <param name="currentThread">`true` to return a value specific to the current thread; `false` to return a global value. The default value is `false`.</param>
  /// <returns>The number of bytes of IL the JIT has compiled.</returns>
  public static long GetCompiledILBytes(bool currentThread = false);

  /// <summary>Gets the number of methods that have been compiled. If `currentThread` is `true`, then this value is scoped to the current thread; otherwise, this is a global value.</summary>
  /// <param name="currentThread">`true` to return a value specific to the current thread; `false` to return a global value. The default value is `false`.</param>
  /// <returns>The number of methods the JIT has compiled.</returns>
  public static long GetCompiledMethodCount(bool currentThread = false);
}
