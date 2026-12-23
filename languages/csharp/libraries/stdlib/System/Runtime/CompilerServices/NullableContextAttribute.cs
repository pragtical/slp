using System.Runtime.CompilerServices;

/// <summary>Reserved for use by a compiler for tracking metadata. This attribute should not be used by developers in source code.</summary>
public class NullableContextAttribute : Attribute {

  /// <summary>Specifies metadata related to nullable reference types.</summary>
  public byte Flag;

  /// <summary>Initializes the attribute.</summary>
  /// <param name="value">The flag value.</param>
  public NullableContextAttribute(byte value);
}
