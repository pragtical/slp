using System.Diagnostics;

/// <summary>Types and Methods attributed with StackTraceHidden will be omitted from the stack trace text shown in StackTrace.ToString() and Exception.StackTrace</summary>
public class StackTraceHiddenAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Diagnostics.StackTraceHiddenAttribute` class.</summary>
  public StackTraceHiddenAttribute();
}
