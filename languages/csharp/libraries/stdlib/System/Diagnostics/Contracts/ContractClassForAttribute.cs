using System.Diagnostics.Contracts;

/// <summary>Specifies that a class is a contract for a type.</summary>
public class ContractClassForAttribute : Attribute {

  /// <summary>Gets the type that this code contract applies to.</summary>
  /// <returns>The type that this contract applies to.</returns>
  public Type TypeContractsAreFor { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Contracts.ContractClassForAttribute` class, specifying the type the current class is a contract for.</summary>
  /// <param name="typeContractsAreFor">The type the current class is a contract for.</param>
  public ContractClassForAttribute(Type typeContractsAreFor);
}
