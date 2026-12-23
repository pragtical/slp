using System.Runtime.InteropServices;

/// <summary>Indicates how to marshal the data between managed and unmanaged code.</summary>
public class MarshalAsAttribute : Attribute {

  /// <summary>Specifies the element type of the unmanaged `System.Runtime.InteropServices.UnmanagedType.LPArray` or `System.Runtime.InteropServices.UnmanagedType.ByValArray`.</summary>
  public UnmanagedType ArraySubType;

  /// <summary>Specifies the parameter index of the unmanaged `iid_is` attribute used by COM.</summary>
  public int IidParameterIndex;

  /// <summary>Provides additional information to a custom marshaler.</summary>
  public string MarshalCookie;

  /// <summary>Specifies the fully qualified name of a custom marshaler.</summary>
  public string MarshalType;

  /// <summary>Implements `System.Runtime.InteropServices.MarshalAsAttribute.MarshalType` as a type.</summary>
  public Type MarshalTypeRef;

  /// <summary>Indicates the element type of the `System.Runtime.InteropServices.UnmanagedType.SafeArray`.</summary>
  public VarEnum SafeArraySubType;

  /// <summary>Indicates the user-defined element type of the `System.Runtime.InteropServices.UnmanagedType.SafeArray`.</summary>
  public Type SafeArrayUserDefinedSubType;

  /// <summary>Indicates the number of elements in the fixed-length array or the number of characters (not bytes) in a string to import.</summary>
  public int SizeConst;

  /// <summary>Indicates the zero-based parameter that contains the count of array elements, similar to `size_is` in COM.</summary>
  public short SizeParamIndex;

  /// <summary>Gets the `System.Runtime.InteropServices.UnmanagedType` value the data is to be marshaled as.</summary>
  /// <returns>The `System.Runtime.InteropServices.UnmanagedType` value the data is to be marshaled as.</returns>
  public UnmanagedType Value { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.MarshalAsAttribute` class with the specified `System.Runtime.InteropServices.UnmanagedType` value.</summary>
  /// <param name="unmanagedType">The value the data is to be marshaled as.</param>
  public MarshalAsAttribute(short unmanagedType);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.MarshalAsAttribute` class with the specified `System.Runtime.InteropServices.UnmanagedType` enumeration member.</summary>
  /// <param name="unmanagedType">The value the data is to be marshaled as.</param>
  public MarshalAsAttribute(UnmanagedType unmanagedType);
}
