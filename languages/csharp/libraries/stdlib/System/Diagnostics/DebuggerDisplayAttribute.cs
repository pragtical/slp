using System.Diagnostics;

/// <summary>Determines how a class or field is displayed in the debugger variable windows.</summary>
public class DebuggerDisplayAttribute : Attribute {

  /// <summary>Gets or sets the name to display in the debugger variable windows.</summary>
  /// <returns>The name to display in the debugger variable windows.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the type of the attribute's target.</summary>
  /// <exception cref="T:System.ArgumentNullException">`System.Diagnostics.DebuggerDisplayAttribute.Target` is set to `null`.</exception>
  /// <returns>The attribute's target type.</returns>
  public Type Target { get; set; }

  /// <summary>Gets or sets the type name of the attribute's target.</summary>
  /// <returns>The name of the attribute's target type.</returns>
  public string TargetTypeName { get; set; }

  /// <summary>Gets or sets the string to display in the type column of the debugger variable windows.</summary>
  /// <returns>The string to display in the type column of the debugger variable windows.</returns>
  public string Type { get; set; }

  /// <summary>Gets the string to display in the value column of the debugger variable windows.</summary>
  /// <returns>The string to display in the value column of the debugger variable.</returns>
  public string Value { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerDisplayAttribute` class.</summary>
  /// <param name="value">The string to be displayed in the value column for instances of the type; an empty string ("") causes the value column to be hidden.</param>
  public DebuggerDisplayAttribute(string value);
}
