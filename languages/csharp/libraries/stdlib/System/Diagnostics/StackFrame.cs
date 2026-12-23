using System.Diagnostics;

/// <summary>Provides information about a `System.Diagnostics.StackFrame`, which represents a function call on the call stack for the current thread.</summary>
public class StackFrame {

  /// <summary>Defines the value that is returned from the `System.Diagnostics.StackFrame.GetNativeOffset` or `System.Diagnostics.StackFrame.GetILOffset` method when the native or Microsoft intermediate language (MSIL) offset is unknown. This field is constant.</summary>
  public const int OFFSET_UNKNOWN;

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackFrame` class.</summary>
  public StackFrame();

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackFrame` class, optionally capturing source information.</summary>
  public StackFrame(bool needFileInfo);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackFrame` class that corresponds to a frame above the current stack frame.</summary>
  /// <param name="skipFrames">The number of frames up the stack to skip.</param>
  public StackFrame(int skipFrames);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackFrame` class that corresponds to a frame above the current stack frame, optionally capturing source information.</summary>
  /// <param name="skipFrames">The number of frames up the stack to skip.</param>
  public StackFrame(int skipFrames, bool needFileInfo);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackFrame` class that contains only the given file name and line number.</summary>
  /// <param name="fileName">The file name.</param>
  /// <param name="lineNumber">The line number in the specified file.</param>
  public StackFrame(string fileName, int lineNumber);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackFrame` class that contains only the given file name, line number, and column number.</summary>
  /// <param name="fileName">The file name.</param>
  /// <param name="lineNumber">The line number in the specified file.</param>
  /// <param name="colNumber">The column number in the specified file.</param>
  public StackFrame(string fileName, int lineNumber, int colNumber);

  /// <summary>Gets the column number in the file that contains the code that is executing. This information is typically extracted from the debugging symbols for the executable.</summary>
  /// <returns>The file column number, or 0 (zero) if the file column number cannot be determined.</returns>
  public int GetFileColumnNumber();

  /// <summary>Gets the line number in the file that contains the code that is executing. This information is typically extracted from the debugging symbols for the executable.</summary>
  /// <returns>The file line number, or 0 (zero) if the file line number cannot be determined.</returns>
  public int GetFileLineNumber();

  /// <summary>Gets the file name that contains the code that is executing. This information is typically extracted from the debugging symbols for the executable.</summary>
  /// <returns>The file name, or `null` if the file name cannot be determined.</returns>
  public string GetFileName();

  /// <summary>Gets the offset from the start of the Microsoft intermediate language (MSIL) code for the method that is executing. This offset might be an approximation depending on whether or not the just-in-time (JIT) compiler is generating debugging code. The generation of this debugging information is controlled by the `System.Diagnostics.DebuggableAttribute`.</summary>
  /// <returns>The offset from the start of the MSIL code for the method that is executing.</returns>
  public int GetILOffset();

  /// <summary>Gets the method in which the frame is executing.</summary>
  /// <returns>The method in which the frame is executing.</returns>
  public MethodBase GetMethod();

  /// <summary>Gets the offset from the start of the native just-in-time (JIT)-compiled code for the method that is being executed. The generation of this debugging information is controlled by the `System.Diagnostics.DebuggableAttribute` class.</summary>
  /// <returns>The offset from the start of the JIT-compiled code for the method that is being executed.</returns>
  public int GetNativeOffset();

  /// <summary>Builds a readable representation of the stack trace.</summary>
  /// <returns>A readable representation of the stack trace.</returns>
  public string ToString();
}
