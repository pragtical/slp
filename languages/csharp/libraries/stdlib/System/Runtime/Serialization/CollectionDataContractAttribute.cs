using System.Runtime.Serialization;

/// <summary>When applied to a collection type, enables custom specification of the collection item elements. This attribute can be applied only to types that are recognized by the `System.Runtime.Serialization.DataContractSerializer` as valid, serializable collections.</summary>
public class CollectionDataContractAttribute : Attribute {

  /// <summary>Gets whether `System.Runtime.Serialization.CollectionDataContractAttribute.ItemName` has been explicitly set.</summary>
  /// <returns>`true` if the item name has been explicitly set; otherwise, `false`.</returns>
  public bool IsItemNameSetExplicitly { get; }

  /// <summary>Gets whether `System.Runtime.Serialization.CollectionDataContractAttribute.KeyName` has been explicitly set.</summary>
  /// <returns>`true` if the key name has been explicitly set; otherwise, `false`.</returns>
  public bool IsKeyNameSetExplicitly { get; }

  /// <summary>Gets whether `System.Runtime.Serialization.CollectionDataContractAttribute.Name` has been explicitly set.</summary>
  /// <returns>`true` if the name has been explicitly set; otherwise, `false`.</returns>
  public bool IsNameSetExplicitly { get; }

  /// <summary>Gets whether `System.Runtime.Serialization.CollectionDataContractAttribute.Namespace` has been explicitly set.</summary>
  /// <returns>`true` if the item namespace has been explicitly set; otherwise, `false`.</returns>
  public bool IsNamespaceSetExplicitly { get; }

  /// <summary>Gets or sets a value that indicates whether to preserve object reference data.</summary>
  /// <returns>`true` to keep object reference data; otherwise, `false`. The default is `false`.</returns>
  public bool IsReference { get; set; }

  /// <summary>Gets whether reference has been explicitly set.</summary>
  /// <returns>`true` if the reference has been explicitly set; otherwise, `false`.</returns>
  public bool IsReferenceSetExplicitly { get; }

  /// <summary>Gets whether `System.Runtime.Serialization.CollectionDataContractAttribute.ValueName` has been explicitly set.</summary>
  /// <returns>`true` if the value name has been explicitly set; otherwise, `false`.</returns>
  public bool IsValueNameSetExplicitly { get; }

  /// <summary>Gets or sets a custom name for a collection element.</summary>
  /// <returns>The name to apply to collection elements.</returns>
  public string ItemName { get; set; }

  /// <summary>Gets or sets the custom name for a dictionary key name.</summary>
  /// <returns>The name to use instead of the default dictionary key name.</returns>
  public string KeyName { get; set; }

  /// <summary>Gets or sets the data contract name for the collection type.</summary>
  /// <returns>The data contract name for the collection type.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the namespace for the data contract.</summary>
  /// <returns>The namespace of the data contract.</returns>
  public string Namespace { get; set; }

  /// <summary>Gets or sets the custom name for a dictionary value name.</summary>
  /// <returns>The name to use instead of the default dictionary value name.</returns>
  public string ValueName { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.CollectionDataContractAttribute` class.</summary>
  public CollectionDataContractAttribute();
}
