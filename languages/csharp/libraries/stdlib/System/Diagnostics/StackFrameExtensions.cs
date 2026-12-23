using System.Diagnostics;

/// <summary>Provides extension methods for the `System.Diagnostics.StackFrame` class, which represents a function call on the call stack for the current thread.</summary>
public class StackFrameExtensions {

  /// <summary>Returns a pointer to the base address of the native image that this stack frame is executing.</summary>
  /// <param name="stackFrame">A stack frame.</param>
  /// <returns>A pointer to the base address of the native image or `System.IntPtr.Zero` if you're targeting the .NET Framework.</returns>
  public static IntPtr GetNativeImageBase(StackFrame stackFrame);

  /// <summary>Gets an interface pointer to the start of the native code for the method that is being executed.</summary>
  /// <param name="stackFrame">A stack frame.</param>
  /// <returns>An interface pointer to the start of the native code for the method that is being executed or `System.IntPtr.Zero` if you're targeting the .NET Framework.</returns>
  public static IntPtr GetNativeIP(StackFrame stackFrame);

  /// <summary>Indicates whether an offset from the start of the IL code for the method that is executing is available.</summary>
  /// <param name="stackFrame">A stack frame.</param>
  /// <returns>`true` if the offset is available; otherwise, `false`.</returns>
  public static bool HasILOffset(StackFrame stackFrame);

  /// <summary>Indicates whether information about the method in which the specified frame is executing is available.</summary>
  /// <param name="stackFrame">A stack frame.</param>
  /// <returns>`true` if information about the method in which the current frame is executing is available; otherwise, `false`.</returns>
  public static bool HasMethod(StackFrame stackFrame);

  /// <summary>Indicates whether the native image is available for the specified stack frame.</summary>
  /// <param name="stackFrame">A stack frame.</param>
  /// <returns>`true` if a native image is available for this stack frame; otherwise, `false`.</returns>
  public static bool HasNativeImage(StackFrame stackFrame);

  /// <summary>Indicates whether the file that contains the code that the specified stack frame is executing is available.</summary>
  /// <param name="stackFrame">A stack frame.</param>
  /// <returns>`true` if the code that the specified stack frame is executing is available; otherwise, `false`.</returns>
  public static bool HasSource(StackFrame stackFrame);
}
