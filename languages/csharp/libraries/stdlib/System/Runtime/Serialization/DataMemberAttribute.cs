using System.Runtime.Serialization;

/// <summary>When applied to the member of a type, specifies that the member is part of a data contract and is serializable by the `System.Runtime.Serialization.DataContractSerializer`.</summary>
public class DataMemberAttribute : Attribute {

  /// <summary>Gets or sets a value that specifies whether to serialize the default value for a field or property being serialized.</summary>
  /// <returns>`true` if the default value for a member should be generated in the serialization stream; otherwise, `false`. The default is `true`.</returns>
  public bool EmitDefaultValue { get; set; }

  /// <summary>Gets whether `System.Runtime.Serialization.DataMemberAttribute.Name` has been explicitly set.</summary>
  /// <returns>`true` if the name has been explicitly set; otherwise, `false`.</returns>
  public bool IsNameSetExplicitly { get; }

  /// <summary>Gets or sets a value that instructs the serialization engine that the member must be present when reading or deserializing.</summary>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">the member is not present.</exception>
  /// <returns>`true`, if the member is required; otherwise, `false`.</returns>
  public bool IsRequired { get; set; }

  /// <summary>Gets or sets a data member name.</summary>
  /// <returns>The name of the data member. The default is the name of the target that the attribute is applied to.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the order of serialization and deserialization of a member.</summary>
  /// <returns>The numeric order of serialization or deserialization.</returns>
  public int Order { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataMemberAttribute` class.</summary>
  public DataMemberAttribute();
}
