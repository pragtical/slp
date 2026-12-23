using System.Runtime.Serialization;

/// <summary>Specifies the CLR namespace and XML namespace of the data contract.</summary>
public class ContractNamespaceAttribute : Attribute {

  /// <summary>Gets or sets the CLR namespace of the data contract type.</summary>
  /// <returns>The CLR-legal namespace of a type.</returns>
  public string ClrNamespace { get; set; }

  /// <summary>Gets the namespace of the data contract members.</summary>
  /// <returns>The namespace of the data contract members.</returns>
  public string ContractNamespace { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.ContractNamespaceAttribute` class using the supplied namespace.</summary>
  /// <param name="contractNamespace">The namespace of the contract.</param>
  public ContractNamespaceAttribute(string contractNamespace);
}
