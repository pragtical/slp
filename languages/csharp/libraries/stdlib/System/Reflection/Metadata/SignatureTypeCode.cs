using System.Reflection.Metadata;

/// <summary>Specifies constants that define type codes used in signature encoding.</summary>
public enum SignatureTypeCode {

  /// <summary>Represents an invalid or uninitialized type code. It will not appear in valid signatures.</summary>
  Invalid,

  /// <summary>Represents `System.Void` in signatures.</summary>
  Void,

  /// <summary>Represents a `System.Boolean` in signatures.</summary>
  Boolean,

  /// <summary>Represents a `System.Char` in signatures.</summary>
  Char,

  /// <summary>Represents an `System.SByte` in signatures.</summary>
  SByte,

  /// <summary>Represents a `System.Byte` in signatures.</summary>
  Byte,

  /// <summary>Represents an `System.Int16` in signatures.</summary>
  Int16,

  /// <summary>Represents a `System.UInt16` in signatures.</summary>
  UInt16,

  /// <summary>Represents an `System.Int32` in signatures.</summary>
  Int32,

  /// <summary>Represents a `System.UInt32` in signatures.</summary>
  UInt32,

  /// <summary>Represents an `System.Int64` in signatures.</summary>
  Int64,

  /// <summary>Represents a `System.UInt64` in signatures.</summary>
  UInt64,

  /// <summary>Represents a `System.Single` in signatures.</summary>
  Single,

  /// <summary>Represents a `System.Double` in signatures.</summary>
  Double,

  /// <summary>Represents a `System.String` in signatures.</summary>
  String,

  /// <summary>Represents an unmanaged pointer in signatures. It is followed in the blob by the signature encoding of the underlying type.</summary>
  Pointer,

  /// <summary>Represents managed pointers (byref return values and parameters) in signatures. It is followed in the blob by the signature encoding of the underlying type.</summary>
  ByReference,

  /// <summary>Represents a generic type parameter used within a signature.</summary>
  GenericTypeParameter,

  /// <summary>Represents a generalized `System.Array` in signatures.</summary>
  Array,

  /// <summary>Represents the instantiation of a generic type in signatures.</summary>
  GenericTypeInstance,

  /// <summary>Represents a typed reference in signatures.</summary>
  TypedReference,

  /// <summary>Represents an `System.IntPtr` in signatures.</summary>
  IntPtr,

  /// <summary>Represents a `System.UIntPtr` in signatures.</summary>
  UIntPtr,

  /// <summary>Represents function pointer types in signatures.</summary>
  FunctionPointer,

  /// <summary>Represents an `System.Object` in signatures.</summary>
  Object,

  /// <summary>Represents a single dimensional `System.Array` with a lower bound of 0.</summary>
  SZArray,

  /// <summary>Represents a generic method parameter used within a signature.</summary>
  GenericMethodParameter,

  /// <summary>Represents a custom modifier applied to a type within a signature that the caller must understand.</summary>
  RequiredModifier,

  /// <summary>Represents a custom modifier applied to a type within a signature that the caller can ignore.</summary>
  OptionalModifier,

  /// <summary>Precedes a type `System.Reflection.Metadata.EntityHandle` in signatures. In raw metadata, this is encoded as either ELEMENT_TYPE_CLASS (0x12) for reference types or ELEMENT_TYPE_VALUETYPE (0x11) for value types. This is collapsed to a single code because Windows Runtime projections can project from class to value type or vice-versa, and the raw code is misleading in those cases.</summary>
  TypeHandle,

  /// <summary>Represents a marker to indicate the end of fixed arguments and the beginning of variable arguments.</summary>
  Sentinel,

  /// <summary>Represents a local variable that is pinned by garbage collector.</summary>
  Pinned,
}
