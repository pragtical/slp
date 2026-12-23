using System.Diagnostics.Contracts;

/// <summary>Instructs analysis tools to assume the correctness of an assembly, type, or member without performing static verification.</summary>
public class ContractVerificationAttribute : Attribute {

  /// <summary>Gets the value that indicates whether to verify the contract of the target.</summary>
  /// <returns>`true` if verification is required; otherwise, `false`.</returns>
  public bool Value { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.Contracts.ContractVerificationAttribute` class.</summary>
  /// <param name="value">`true` to require verification; otherwise, `false`.</param>
  public ContractVerificationAttribute(bool value);
}
