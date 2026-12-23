using System.Reflection.Metadata;

/// <summary>Specifies values that represent types of metadata constants.</summary>
public enum ConstantTypeCode {

  /// <summary>An invalid type.</summary>
  Invalid,

  /// <summary>A Boolean type.</summary>
  Boolean,

  /// <summary>A character type.</summary>
  Char,

  /// <summary>A signed 1-byte integer type.</summary>
  SByte,

  /// <summary>An unsigned 1-byte integer.</summary>
  Byte,

  /// <summary>A signed 2-byte integer type.</summary>
  Int16,

  /// <summary>An unsigned 2-byte integer type.</summary>
  UInt16,

  /// <summary>A signed 4-byte integer type.</summary>
  Int32,

  /// <summary>An unsigned 4-byte integer type.</summary>
  UInt32,

  /// <summary>A signed 8-byte integer type.</summary>
  Int64,

  /// <summary>An unsigned 8-byte integer type.</summary>
  UInt64,

  /// <summary>A 4-byte floating point type.</summary>
  Single,

  /// <summary>An 8-byte floating point type.</summary>
  Double,

  /// <summary>A `System.String` type.</summary>
  String,

  /// <summary>A null reference.</summary>
  NullReference,
}
