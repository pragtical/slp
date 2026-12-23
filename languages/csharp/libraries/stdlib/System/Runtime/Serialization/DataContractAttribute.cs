using System.Runtime.Serialization;

/// <summary>Specifies that the type defines or implements a data contract and is serializable by a serializer, such as the `System.Runtime.Serialization.DataContractSerializer`. To make their type serializable, type authors must define a data contract for their type.</summary>
public class DataContractAttribute : Attribute {

  /// <summary>Gets whether `System.Runtime.Serialization.DataContractAttribute.Name` has been explicitly set.</summary>
  /// <returns>`true` if the name has been explicitly set; otherwise, `false`.</returns>
  public bool IsNameSetExplicitly { get; }

  /// <summary>Gets whether `System.Runtime.Serialization.DataContractAttribute.Namespace` has been explicitly set.</summary>
  /// <returns>`true` if the namespace has been explicitly set; otherwise, `false`.</returns>
  public bool IsNamespaceSetExplicitly { get; }

  /// <summary>Gets or sets a value that indicates whether to preserve object reference data.</summary>
  /// <returns>`true` to keep object reference data using standard XML; otherwise, `false`. The default is `false`.</returns>
  public bool IsReference { get; set; }

  /// <summary>Gets whether `System.Runtime.Serialization.DataContractAttribute.IsReference` has been explicitly set.</summary>
  /// <returns>`true` if the reference has been explicitly set; otherwise, `false`.</returns>
  public bool IsReferenceSetExplicitly { get; }

  /// <summary>Gets or sets the name of the data contract for the type.</summary>
  /// <returns>The local name of a data contract. The default is the name of the class that the attribute is applied to.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets the namespace for the data contract for the type.</summary>
  /// <returns>The namespace of the contract.</returns>
  public string Namespace { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.DataContractAttribute` class.</summary>
  public DataContractAttribute();
}
