using System.Runtime.InteropServices.Java;

/// <summary>Use `StronglyConnectedComponent` from `System.Runtime.InteropServices.Java.StronglyConnectedComponent`.</summary>
public struct StronglyConnectedComponent {

  /// <summary>Specifies the number of objects in each collection.</summary>
  public UIntPtr Count;

  /// <summary>Contains pointers to context passed during creation of each GCHandle.</summary>
  public void** Contexts;
}
