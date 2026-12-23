using System.Runtime.CompilerServices;

/// <summary>Disables the built-in runtime managed/unmanaged marshalling subsystem for P/Invokes, Delegate types, and unmanaged function pointer invocations.</summary>
public class DisableRuntimeMarshallingAttribute : Attribute {

  /// <summary>Initializes a `System.Runtime.CompilerServices.DisableRuntimeMarshallingAttribute` instance with default values.</summary>
  public DisableRuntimeMarshallingAttribute();
}
