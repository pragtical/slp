using System.Reflection.Metadata;

/// <summary>Specifies type codes used to encode the types of values in a `System.Reflection.Metadata.CustomAttributeValue` blob.</summary>
public enum SerializationTypeCode {

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Invalid`.</summary>
  Invalid,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Boolean`.</summary>
  Boolean,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Char`.</summary>
  Char,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.SByte`.</summary>
  SByte,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Byte`.</summary>
  Byte,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Int16`.</summary>
  Int16,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.UInt16`.</summary>
  UInt16,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Int32`.</summary>
  Int32,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.UInt32`.</summary>
  UInt32,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Int64`.</summary>
  Int64,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.UInt64`.</summary>
  UInt64,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Single`.</summary>
  Single,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.Double`.</summary>
  Double,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.String`.</summary>
  String,

  /// <summary>A value equivalent to `System.Reflection.Metadata.SignatureTypeCode.SZArray`.</summary>
  SZArray,

  /// <summary>The attribute argument is a `System.Type` instance.</summary>
  Type,

  /// <summary>The attribute argument is "boxed" (passed to a parameter, field, or property of type object) and carries type information in the attribute blob.</summary>
  TaggedObject,

  /// <summary>The attribute argument is an Enum instance.</summary>
  Enum,
}
