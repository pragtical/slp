using System.Diagnostics.Contracts;

/// <summary>Specifies the type of contract that failed.</summary>
public enum ContractFailureKind {

  /// <summary>A `erload:System.Diagnostics.Contracts.Contract.Requires` contract failed.</summary>
  Precondition,

  /// <summary>An `erload:System.Diagnostics.Contracts.Contract.Ensures` contract failed.</summary>
  Postcondition,

  /// <summary>An `erload:System.Diagnostics.Contracts.Contract.EnsuresOnThrow` contract failed.</summary>
  PostconditionOnException,

  /// <summary>An `erload:System.Diagnostics.Contracts.Contract.Invariant` contract failed.</summary>
  Invariant,

  /// <summary>An `erload:System.Diagnostics.Contracts.Contract.Assert` contract failed.</summary>
  Assert,

  /// <summary>An `erload:System.Diagnostics.Contracts.Contract.Assume` contract failed.</summary>
  Assume,
}
