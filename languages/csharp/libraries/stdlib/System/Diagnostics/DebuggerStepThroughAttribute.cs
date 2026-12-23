using System.Diagnostics;

/// <summary>Instructs the debugger to step through the code instead of stepping into the code. This class cannot be inherited.</summary>
public class DebuggerStepThroughAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerStepThroughAttribute` class.</summary>
  public DebuggerStepThroughAttribute();
}
