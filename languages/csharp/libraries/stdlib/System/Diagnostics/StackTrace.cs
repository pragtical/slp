using System.Diagnostics;

/// <summary>Represents a stack trace, which is an ordered collection of one or more stack frames.</summary>
public class StackTrace {

  /// <summary>Defines the default for the number of methods to omit from the stack trace. This field is constant.</summary>
  public const int METHODS_TO_SKIP;

  /// <summary>Gets the number of frames in the stack trace.</summary>
  /// <returns>The number of frames in the stack trace.</returns>
  public int FrameCount { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class from the caller's frame.</summary>
  public StackTrace();

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class from the caller's frame, optionally capturing source information.</summary>
  /// <param name="fNeedFileInfo">`true` to capture the file name, line number, and column number; otherwise, `false`.</param>
  public StackTrace(bool fNeedFileInfo);

  /// <summary>Constructs a stack trace from a set of `System.Diagnostics.StackFrame` objects.</summary>
  /// <param name="frames">The set of stack frames that should be present in the stack trace.</param>
  public StackTrace(IEnumerable<StackFrame> frames);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class that contains a single frame.</summary>
  /// <param name="frame">The frame that the `System.Diagnostics.StackTrace` object should contain.</param>
  public StackTrace(StackFrame frame);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class using the provided exception object.</summary>
  /// <param name="e">The exception object from which to construct the stack trace.</param>
  /// <exception cref="T:System.ArgumentNullException">The parameter `e` is `null`.</exception>
  public StackTrace(Exception e);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class, using the provided exception object and optionally capturing source information.</summary>
  /// <param name="e">The exception object from which to construct the stack trace.</param>
  /// <param name="fNeedFileInfo">`true` to capture the file name, line number, and column number; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The parameter `e` is `null`.</exception>
  public StackTrace(Exception e, bool fNeedFileInfo);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class using the provided exception object and skipping the specified number of frames.</summary>
  /// <param name="e">The exception object from which to construct the stack trace.</param>
  /// <param name="skipFrames">The number of frames up the stack from which to start the trace.</param>
  /// <exception cref="T:System.ArgumentNullException">The parameter `e` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `skipFrames` parameter is negative.</exception>
  public StackTrace(Exception e, int skipFrames);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class using the provided exception object, skipping the specified number of frames and optionally capturing source information.</summary>
  /// <param name="e">The exception object from which to construct the stack trace.</param>
  /// <param name="skipFrames">The number of frames up the stack from which to start the trace.</param>
  /// <param name="fNeedFileInfo">`true` to capture the file name, line number, and column number; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The parameter `e` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `skipFrames` parameter is negative.</exception>
  public StackTrace(Exception e, int skipFrames, bool fNeedFileInfo);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class from the caller's frame, skipping the specified number of frames.</summary>
  /// <param name="skipFrames">The number of frames up the stack from which to start the trace.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `skipFrames` parameter is negative.</exception>
  public StackTrace(int skipFrames);

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTrace` class from the caller's frame, skipping the specified number of frames and optionally capturing source information.</summary>
  /// <param name="skipFrames">The number of frames up the stack from which to start the trace.</param>
  /// <param name="fNeedFileInfo">`true` to capture the file name, line number, and column number; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `skipFrames` parameter is negative.</exception>
  public StackTrace(int skipFrames, bool fNeedFileInfo);

  /// <summary>Gets the specified stack frame.</summary>
  /// <param name="index">The index of the stack frame requested.</param>
  /// <returns>The specified stack frame.</returns>
  public StackFrame GetFrame(int index);

  /// <summary>Returns a copy of all stack frames in the current stack trace.</summary>
  /// <returns>An array of type `System.Diagnostics.StackFrame` representing the function calls in the stack trace.</returns>
  public StackFrame[] GetFrames();

  /// <summary>Builds a readable representation of the stack trace.</summary>
  /// <returns>A readable representation of the stack trace.</returns>
  public string ToString();
}
