using System.Runtime.InteropServices;

/// <summary>Indicates that a garbage collection transition should be skipped when an unmanaged function call is made.</summary>
public class SuppressGCTransitionAttribute : Attribute {

  /// <summary>Instance constructor.</summary>
  public SuppressGCTransitionAttribute();
}
