using System.Runtime.InteropServices.Marshalling;

/// <summary>Attribute used to provide a custom marshaller type or size information for marshalling.</summary>
public class MarshalUsingAttribute : Attribute {

  /// <summary>A constant string that represents the name of the return value for `System.Runtime.InteropServices.Marshalling.MarshalUsingAttribute.CountElementName`.</summary>
  public const string ReturnsCountValue;

  /// <summary>Gets the marshaller type used to convert the attributed type from managed to native code.</summary>
  public Type NativeType { get; }

  /// <summary>Gets or sets the name of the parameter that will provide the size of the collection when marshalling from unmanaged to managed, or `System.Runtime.InteropServices.Marshalling.MarshalUsingAttribute.ReturnsCountValue` if the return value provides the size.</summary>
  public string CountElementName { get; set; }

  /// <summary>If a collection is constant size, gets or sets the size of the collection when marshalling from unmanaged to managed.</summary>
  public int ConstantElementCount { get; set; }

  /// <summary>Gets or sets the indirection depth this marshalling info is provided for.</summary>
  public int ElementIndirectionDepth { get; set; }

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.Marshalling.MarshalUsingAttribute` that provides only size information.</summary>
  public MarshalUsingAttribute();

  /// <summary>Initializes a new instance of `System.Runtime.InteropServices.Marshalling.MarshalUsingAttribute` that provides a native marshalling type and optionally size information.</summary>
  /// <param name="nativeType">The marshaller type used to convert the attributed type from managed to native code.</param>
  public MarshalUsingAttribute(Type nativeType);
}
