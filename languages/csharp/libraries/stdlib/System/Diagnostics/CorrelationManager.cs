using System.Diagnostics;

/// <summary>Correlates traces that are part of a logical transaction.</summary>
public class CorrelationManager {

  /// <summary>Gets or sets the identity for a global activity.</summary>
  /// <returns>A `System.Guid` structure that identifies the global activity.</returns>
  public Guid ActivityId { get; set; }

  /// <summary>Gets the logical operation stack from the call context.</summary>
  /// <returns>A `System.Collections.Stack` object that represents the logical operation stack for the call context.</returns>
  public Stack LogicalOperationStack { get; }

  /// <summary>Starts a logical operation on a thread.</summary>
  public void StartLogicalOperation();

  /// <summary>Starts a logical operation with the specified identity on a thread.</summary>
  /// <param name="operationId">An object identifying the operation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `operationId` parameter is `null`.</exception>
  public void StartLogicalOperation(object operationId);

  /// <summary>Stops the current logical operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.CorrelationManager.LogicalOperationStack` property is an empty stack.</exception>
  public void StopLogicalOperation();
}
