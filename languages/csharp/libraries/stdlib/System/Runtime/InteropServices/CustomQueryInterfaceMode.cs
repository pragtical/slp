using System.Runtime.InteropServices;

/// <summary>Indicates whether the `System.Runtime.InteropServices.Marshal.GetComInterfaceForObject(System.Object,System.Type,System.Runtime.InteropServices.CustomQueryInterfaceMode)` method's IUnknown::QueryInterface calls can use the `System.Runtime.InteropServices.ICustomQueryInterface` interface.</summary>
public enum CustomQueryInterfaceMode {

  /// <summary>IUnknown::QueryInterface method calls should ignore the `System.Runtime.InteropServices.ICustomQueryInterface` interface.</summary>
  Ignore,

  /// <summary>IUnknown::QueryInterface method calls can use the `System.Runtime.InteropServices.ICustomQueryInterface` interface. When you use this value, the `System.Runtime.InteropServices.Marshal.GetComInterfaceForObject(System.Object,System.Type,System.Runtime.InteropServices.CustomQueryInterfaceMode)` method overload functions like the `System.Runtime.InteropServices.Marshal.GetComInterfaceForObject(System.Object,System.Type)` overload.</summary>
  Allow,
}
