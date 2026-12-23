using System.Diagnostics;

/// <summary>Represents diagnostic information about a method. Information provided by this class is similar to information provided by `System.Reflection.MethodBase` but it's meant for logging and tracing purposes.</summary>
public class DiagnosticMethodInfo {

  /// <summary>Gets the name of the method.</summary>
  public string Name { get; }

  /// <summary>Gets the fully qualified name of the type that owns this method, including its namespace but not its assembly.</summary>
  public string DeclaringTypeName { get; }

  /// <summary>Gets the display name of the assembly that owns this method.</summary>
  public string DeclaringAssemblyName { get; }

  /// <summary>Creates a `System.Diagnostics.DiagnosticMethodInfo` that represents the target of the delegate.</summary>
  /// <param name="delegate">The delegate to examine.</param>
  /// <returns>An object that represents the method.</returns>
  public static DiagnosticMethodInfo Create(Delegate delegate);

  /// <summary>Creates a `System.Diagnostics.DiagnosticMethodInfo` that represents the method this stack frame is associtated with.</summary>
  /// <param name="frame">The stack frame to examine.</param>
  /// <returns>An object that represents the stack frame.</returns>
  public static DiagnosticMethodInfo Create(StackFrame frame);
}
