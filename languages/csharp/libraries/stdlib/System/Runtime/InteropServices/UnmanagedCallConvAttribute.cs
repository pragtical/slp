using System.Runtime.InteropServices;

/// <summary>Specifies the calling convention required to call P/Invoke methods implemented in unmanaged code.</summary>
public class UnmanagedCallConvAttribute : Attribute {

  /// <summary>Optional. Types indicating calling conventions for the unmanaged target.</summary>
  public Type[] CallConvs;

  /// <summary>Initializes a new `System.Runtime.InteropServices.UnmanagedCallConvAttribute` instance.</summary>
  public UnmanagedCallConvAttribute();
}
