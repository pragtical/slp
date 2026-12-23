using System.Diagnostics;

/// <summary>Determines if and how a member is displayed in the debugger variable windows. This class cannot be inherited.</summary>
public class DebuggerBrowsableAttribute : Attribute {

  /// <summary>Gets the display state for the attribute.</summary>
  /// <returns>One of the `System.Diagnostics.DebuggerBrowsableState` values.</returns>
  public DebuggerBrowsableState State { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerBrowsableAttribute` class.</summary>
  /// <param name="state">One of the `System.Diagnostics.DebuggerBrowsableState` values that specifies how to display the member.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`state` is not one of the `System.Diagnostics.DebuggerBrowsableState` values.</exception>
  public DebuggerBrowsableAttribute(DebuggerBrowsableState state);
}
