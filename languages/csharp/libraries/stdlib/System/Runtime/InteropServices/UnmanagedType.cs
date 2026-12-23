using System.Runtime.InteropServices;

/// <summary>Identifies how to marshal parameters or fields to unmanaged code.</summary>
public enum UnmanagedType {

  /// <summary>A 4-byte Boolean value (`true` != 0, `false` = 0). This is the Win32 BOOL type.</summary>
  Bool,

  /// <summary>A 1-byte signed integer. You can use this member to transform a Boolean value into a 1-byte, C-style `bool` (`true` = 1, `false` = 0).</summary>
  I1,

  /// <summary>A 1-byte unsigned integer.</summary>
  U1,

  /// <summary>A 2-byte signed integer.</summary>
  I2,

  /// <summary>A 2-byte unsigned integer.</summary>
  U2,

  /// <summary>A 4-byte signed integer.</summary>
  I4,

  /// <summary>A 4-byte unsigned integer.</summary>
  U4,

  /// <summary>An 8-byte signed integer.</summary>
  I8,

  /// <summary>An 8-byte unsigned integer.</summary>
  U8,

  /// <summary>A 4-byte floating-point number.</summary>
  R4,

  /// <summary>An 8-byte floating-point number.</summary>
  R8,

  /// <summary>A currency type. Used on a `System.Decimal` to marshal the decimal value as a COM currency type instead of as a `Decimal`.</summary>
  Currency,

  /// <summary>A Unicode character string that is a length-prefixed double byte. You can use this member, which is the default string in COM, on the `System.String` data type.</summary>
  BStr,

  /// <summary>A single byte, null-terminated ANSI character string. You can use this member on the `System.String` and `System.Text.StringBuilder` data types.</summary>
  LPStr,

  /// <summary>A 2-byte, null-terminated Unicode character string. You cannot use the `LPWStr` value with an unmanaged string unless the string was created by using the unmanaged `CoTaskMemAlloc` function.</summary>
  LPWStr,

  /// <summary>A Unicode character string. This value is supported only for platform invoke and not for COM interop, because exporting a string of type `LPTStr` is not supported.</summary>
  LPTStr,

  /// <summary>Used for in-line, fixed-length character arrays that appear within a structure. `ByValTStr` types behave like C-style, fixed-size strings inside a structure (for example, `char s[5]`). The character type used with `ByValTStr` is determined by the `System.Runtime.InteropServices.CharSet` argument of the `System.Runtime.InteropServices.StructLayoutAttribute` attribute applied to the containing structure. Always use the `System.Runtime.InteropServices.MarshalAsAttribute.SizeConst` field to indicate the size of the array.</summary>
  ByValTStr,

  /// <summary>A COM `IUnknown` pointer. You can use this member on the `System.Object` data type.</summary>
  IUnknown,

  /// <summary>A COM `IDispatch` pointer (`Object` in Microsoft Visual Basic 6.0).</summary>
  IDispatch,

  /// <summary>A VARIANT, which is used to marshal managed formatted classes and value types.</summary>
  Struct,

  /// <summary>A COM interface pointer. The `System.Guid` of the interface is obtained from the class metadata. Use this member to specify the exact interface type or the default interface type if you apply it to a class. This member produces the same behavior as `System.Runtime.InteropServices.UnmanagedType.IUnknown` when you apply it to the `System.Object` data type.</summary>
  Interface,

  /// <summary>A `SafeArray`, which is a self-describing array that carries the type, rank, and bounds of the associated array data. You can use this member with the `System.Runtime.InteropServices.MarshalAsAttribute.SafeArraySubType` field to override the default element type.</summary>
  SafeArray,

  /// <summary>When the `System.Runtime.InteropServices.MarshalAsAttribute.Value` property is set to `ByValArray`, the `System.Runtime.InteropServices.MarshalAsAttribute.SizeConst` field must be set to indicate the number of elements in the array. The `System.Runtime.InteropServices.MarshalAsAttribute.ArraySubType` field can optionally contain the `System.Runtime.InteropServices.UnmanagedType` of the array elements when it is necessary to differentiate among string types. You can use this `System.Runtime.InteropServices.UnmanagedType` only on an array that whose elements appear as fields in a structure.</summary>
  ByValArray,

  /// <summary>A platform-dependent, signed integer: 4 bytes on 32-bit Windows, 8 bytes on 64-bit Windows.</summary>
  SysInt,

  /// <summary>A platform-dependent, unsigned integer: 4 bytes on 32-bit Windows, 8 bytes on 64-bit Windows.</summary>
  SysUInt,

  /// <summary>A value that enables Visual Basic to change a string in unmanaged code and have the results reflected in managed code. This value is only supported for platform invoke.</summary>
  VBByRefStr,

  /// <summary>An ANSI character string that is a length-prefixed single byte. You can use this member on the `System.String` data type.</summary>
  AnsiBStr,

  /// <summary>A length-prefixed, Unicode `char` string. You rarely use this BSTR-like member.</summary>
  TBStr,

  /// <summary>A 2-byte, OLE-defined VARIANT_BOOL type (`true` = -1, `false` = 0).</summary>
  VariantBool,

  /// <summary>An integer that can be used as a C-style function pointer. You can use this member on a `System.Delegate` data type or on a type that inherits from a `System.Delegate`.</summary>
  FunctionPtr,

  /// <summary>A dynamic type that determines the type of an object at run time and marshals the object as that type. This member is valid for platform invoke methods only.</summary>
  AsAny,

  /// <summary>A pointer to the first element of a C-style array. When marshaling from managed to unmanaged code, the length of the array is determined by the length of the managed array. When marshaling from unmanaged to managed code, the length of the array is determined from the `System.Runtime.InteropServices.MarshalAsAttribute.SizeConst` and `System.Runtime.InteropServices.MarshalAsAttribute.SizeParamIndex` fields, optionally followed by the unmanaged type of the elements within the array when it is necessary to differentiate among string types.</summary>
  LPArray,

  /// <summary>A pointer to a C-style structure that you use to marshal managed formatted classes. This member is valid for platform invoke methods only.</summary>
  LPStruct,

  /// <summary>Specifies the custom marshaler class when used with the `System.Runtime.InteropServices.MarshalAsAttribute.MarshalType` or `System.Runtime.InteropServices.MarshalAsAttribute.MarshalTypeRef` field. The `System.Runtime.InteropServices.MarshalAsAttribute.MarshalCookie` field can be used to pass additional information to the custom marshaler. You can use this member on any reference type. This member is valid for parameters and return values only. It cannot be used on fields.</summary>
  CustomMarshaler,

  /// <summary>A native type that is associated with an `System.Runtime.InteropServices.UnmanagedType.I4` or an `System.Runtime.InteropServices.UnmanagedType.U4` and that causes the parameter to be exported as an HRESULT in the exported type library.</summary>
  Error,

  /// <summary>A Windows Runtime interface pointer. You can use this member on the `System.Object` data type. Built-in support for WinRT was removed in .NET 5.</summary>
  IInspectable,

  /// <summary>A Windows Runtime string. You can use this member on the `System.String` data type. Built-in support for WinRT was removed in .NET 5. See Formerly built-in supported types for workaround.</summary>
  HString,

  /// <summary>A pointer to a UTF-8 encoded string.</summary>
  LPUTF8Str,
}
