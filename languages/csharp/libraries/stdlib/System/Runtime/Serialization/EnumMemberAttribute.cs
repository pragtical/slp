using System.Runtime.Serialization;

/// <summary>Specifies that the field is an enumeration member and should be serialized.</summary>
public class EnumMemberAttribute : Attribute {

  /// <summary>Gets whether the `System.Runtime.Serialization.EnumMemberAttribute.Value` has been explicitly set.</summary>
  /// <returns>`true` if the value has been explicitly set; otherwise, `false`.</returns>
  public bool IsValueSetExplicitly { get; }

  /// <summary>Gets or sets the value associated with the enumeration member the attribute is applied to.</summary>
  /// <returns>The value associated with the enumeration member.</returns>
  public string Value { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.EnumMemberAttribute` class.</summary>
  public EnumMemberAttribute();
}
