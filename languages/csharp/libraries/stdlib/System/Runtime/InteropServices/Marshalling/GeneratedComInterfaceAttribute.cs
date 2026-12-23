using System.Runtime.InteropServices.Marshalling;

/// <summary>Specifies that the attributed type is a COM interface and that the source generator should generate code for it.</summary>
public class GeneratedComInterfaceAttribute : Attribute {

  /// <summary>Options for how to generate COM interface interop with the COM interop source generator.</summary>
  public ComInterfaceOptions Options { get; set; }

  /// <summary>Gets or sets a value that specifies how to marshal string arguments to all methods on the interface. If the attributed interface inherits from another interface with `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute`, it must have the same values for `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute.StringMarshalling` and `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute.StringMarshallingCustomType`.</summary>
  public StringMarshalling StringMarshalling { get; set; }

  /// <summary>Gets or sets the `System.Type` used to control how string arguments are marshalled for all methods on the interface. If the attributed interface inherits from another interface with `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute`, it must have the same values for `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute.StringMarshalling` and `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute.StringMarshallingCustomType`.</summary>
  public Type StringMarshallingCustomType { get; set; }

  /// <summary>Gets or sets the `System.Type` used to control how exceptions are marshalled for all methods on the interface.</summary>
  public Type ExceptionToUnmanagedMarshaller { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.Marshalling.GeneratedComInterfaceAttribute` class.</summary>
  public GeneratedComInterfaceAttribute();
}
