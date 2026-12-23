using System.Diagnostics.Contracts;

/// <summary>Specifies that a separate type contains the code contracts for this type.</summary>
public class ContractClassAttribute : Attribute {

  /// <summary>Gets the type that contains the code contracts for this type.</summary>
  /// <returns>The type that contains the code contracts for this type.</returns>
  public Type TypeContainingContracts { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Contracts.ContractClassAttribute` class.</summary>
  /// <param name="typeContainingContracts">The type that contains the code contracts for this type.</param>
  public ContractClassAttribute(Type typeContainingContracts);
}
