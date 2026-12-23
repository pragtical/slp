using System.Reflection.Metadata;

/// <summary>Specifies additional flags that can be applied to method signatures. The underlying values of the fields in this type correspond to the representation in the leading signature byte represented by a `System.Reflection.Metadata.SignatureHeader` structure.</summary>
public enum SignatureAttributes {

  /// <summary>No flags.</summary>
  None,

  /// <summary>A generic method.</summary>
  Generic,

  /// <summary>An instance method. The Ecma 335 CLI Specification refers to this flag as `HAS_THIS`.</summary>
  Instance,

  /// <summary>Indicates the first explicitly declared parameter that represents the instance pointer.</summary>
  ExplicitThis,
}
