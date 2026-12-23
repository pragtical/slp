using System.Runtime.InteropServices;

/// <summary>Indicates whether a managed interface is dual, dispatch-only, or `IUnknown` -only when exposed to COM.</summary>
public class InterfaceTypeAttribute : Attribute {

  /// <summary>Gets the `System.Runtime.InteropServices.ComInterfaceType` value that describes how the interface should be exposed to COM.</summary>
  /// <returns>The `System.Runtime.InteropServices.ComInterfaceType` value that describes how the interface should be exposed to COM.</returns>
  public ComInterfaceType Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.InterfaceTypeAttribute` class with the specified `System.Runtime.InteropServices.ComInterfaceType` enumeration member.</summary>
  /// <param name="interfaceType">Describes how the interface should be exposed to COM clients.</param>
  public InterfaceTypeAttribute(short interfaceType);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.InterfaceTypeAttribute` class with the specified `System.Runtime.InteropServices.ComInterfaceType` enumeration member.</summary>
  /// <param name="interfaceType">One of the `System.Runtime.InteropServices.ComInterfaceType` values that describes how the interface should be exposed to COM clients.</param>
  public InterfaceTypeAttribute(ComInterfaceType interfaceType);
}
