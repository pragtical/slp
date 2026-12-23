using System.Reflection.Metadata;

/// <summary>Represents the signature characteristics specified by the leading byte of signature blobs.</summary>
public struct SignatureHeader {

  /// <summary>Gets the mask value for the calling convention or signature kind. The default `System.Reflection.Metadata.SignatureHeader.CallingConventionOrKindMask` value is 15 (0x0F).</summary>
  public const byte CallingConventionOrKindMask;

  /// <summary>Gets the signature attributes.</summary>
  /// <returns>The attributes.</returns>
  public SignatureAttributes Attributes { get; }

  /// <summary>Gets the calling convention.</summary>
  /// <returns>The calling convention.</returns>
  public SignatureCallingConvention CallingConvention { get; }

  /// <summary>Gets a value that indicates whether this `System.Reflection.Metadata.SignatureHeader` structure has the `System.Reflection.Metadata.SignatureAttributes.ExplicitThis` signature attribute.</summary>
  /// <returns>`true` if the `System.Reflection.Metadata.SignatureAttributes.ExplicitThis` attribute is present; otherwise, `false`.</returns>
  public bool HasExplicitThis { get; }

  /// <summary>Gets a value that indicates whether this `System.Reflection.Metadata.SignatureHeader` structure has the `System.Reflection.Metadata.SignatureAttributes.Generic` signature attribute.</summary>
  /// <returns>`true` if the `System.Reflection.Metadata.SignatureAttributes.Generic` attribute is present; otherwise, `false`.</returns>
  public bool IsGeneric { get; }

  /// <summary>Gets a value that indicates whether this `System.Reflection.Metadata.SignatureHeader` structure has the `System.Reflection.Metadata.SignatureAttributes.Instance` signature attribute.</summary>
  /// <returns>`true` if the `System.Reflection.Metadata.SignatureAttributes.Instance` attribute is present; otherwise, `false`.</returns>
  public bool IsInstance { get; }

  /// <summary>Gets the signature kind.</summary>
  /// <returns>The signature kind.</returns>
  public SignatureKind Kind { get; }

  /// <summary>Gets the raw value of the header byte.</summary>
  /// <returns>The raw value of the header byte.</returns>
  public byte RawValue { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.SignatureHeader` structure using the specified byte value.</summary>
  /// <param name="rawValue">The byte.</param>
  public SignatureHeader(byte rawValue);

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.SignatureHeader` structure using the specified signature kind, calling convention and signature attributes.</summary>
  /// <param name="kind">The signature kind.</param>
  /// <param name="convention">The calling convention.</param>
  /// <param name="attributes">The signature attributes.</param>
  public SignatureHeader(SignatureKind kind, SignatureCallingConvention convention, SignatureAttributes attributes);

  /// <summary>Compares the specified object with this `System.Reflection.Metadata.SignatureHeader` for equality.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the objects are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Compares two `System.Reflection.Metadata.SignatureHeader` values for equality.</summary>
  /// <param name="other">The value to compare.</param>
  /// <returns>`true` if the values are equal; otherwise, `false`.</returns>
  public bool Equals(SignatureHeader other);

  /// <summary>Gets a hash code for the current object.</summary>
  /// <returns>A hash code for the current object.</returns>
  public int GetHashCode();

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
