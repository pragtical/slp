using System.Runtime.InteropServices.Marshalling;

/// <summary>Attribute used to provide a default custom marshaller type for a given managed type.</summary>
public class NativeMarshallingAttribute : Attribute {

  /// <summary>Gets the marshaller type used to convert the attributed type from managed to native code.</summary>
  public Type NativeType { get; }

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.Marshalling.NativeMarshallingAttribute` that provides a native marshalling type.</summary>
  /// <param name="nativeType">The marshaller type used to convert the attributed type from managed to native code.</param>
  public NativeMarshallingAttribute(Type nativeType);
}
