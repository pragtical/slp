using System.Runtime.InteropServices;

/// <summary>Any method marked with `System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute` can be directly called from native code. The function token can be loaded to a local variable using the address-of operator in C# and passed as a callback to a native method.</summary>
public class UnmanagedCallersOnlyAttribute : Attribute {

  /// <summary>Read `UnmanagedCallersOnlyAttribute.AssociatedSourceType` as a `Type` value.</summary>
  public Type AssociatedSourceType;

  /// <summary>Optional. If omitted, the runtime will use the default platform calling convention.</summary>
  public Type[] CallConvs;

  /// <summary>Optional. If omitted, no named export is emitted during compilation.</summary>
  public string EntryPoint;

  /// <summary>Initializes a new `System.Runtime.InteropServices.UnmanagedCallersOnlyAttribute` instance.</summary>
  public UnmanagedCallersOnlyAttribute();
}
