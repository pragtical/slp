using System.Runtime.CompilerServices;

/// <summary>Provides methods that the binary rewriter uses to handle contract failures.</summary>
public class ContractHelper {

  /// <summary>Used by the binary rewriter to activate the default failure behavior.</summary>
  /// <param name="failureKind">One of the enumeration values that specifies the type of failure.</param>
  /// <param name="userMessage">Additional user information.</param>
  /// <param name="conditionText">The description of the condition that caused the failure.</param>
  /// <param name="innerException">The inner exception that caused the current exception.</param>
  /// <exception cref="T:System.ArgumentException">`failureKind` is not a valid `System.Diagnostics.Contracts.ContractFailureKind` value.</exception>
  /// <returns>A null reference (`Nothing` in Visual Basic) if the event was handled and should not trigger a failure; otherwise, returns the localized failure message.</returns>
  public static string RaiseContractFailedEvent(ContractFailureKind failureKind, string userMessage, string conditionText, Exception innerException);

  /// <summary>Triggers the default failure behavior.</summary>
  /// <param name="kind">One of the enumeration values that specifies the type of failure.</param>
  /// <param name="displayMessage">The message to display.</param>
  /// <param name="userMessage">Additional user information.</param>
  /// <param name="conditionText">The description of the condition that caused the failure.</param>
  /// <param name="innerException">The inner exception that caused the current exception.</param>
  public static void TriggerFailure(ContractFailureKind kind, string displayMessage, string userMessage, string conditionText, Exception innerException);
}
