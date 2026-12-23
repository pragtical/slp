using System.Diagnostics.Contracts;

/// <summary>Provides methods and data for the `System.Diagnostics.Contracts.Contract.ContractFailed` event.</summary>
public class ContractFailedEventArgs : EventArgs {

  /// <summary>Gets the condition for the failure of the contract.</summary>
  /// <returns>The condition for the failure.</returns>
  public string Condition { get; }

  /// <summary>Gets the type of contract that failed.</summary>
  /// <returns>One of the enumeration values that specifies the type of contract that failed.</returns>
  public ContractFailureKind FailureKind { get; }

  /// <summary>Indicates whether the `System.Diagnostics.Contracts.Contract.ContractFailed` event has been handled.</summary>
  /// <returns>`true` if the event has been handled; otherwise, `false`.</returns>
  public bool Handled { get; }

  /// <summary>Gets the message that describes the `System.Diagnostics.Contracts.Contract.ContractFailed` event.</summary>
  /// <returns>The message that describes the event.</returns>
  public string Message { get; }

  /// <summary>Gets the original exception that caused the `System.Diagnostics.Contracts.Contract.ContractFailed` event.</summary>
  /// <returns>The exception that caused the event.</returns>
  public Exception OriginalException { get; }

  /// <summary>Indicates whether the code contract escalation policy should be applied.</summary>
  /// <returns>`true` to apply the escalation policy; otherwise, `false`. The default is `false`.</returns>
  public bool Unwind { get; }

  /// <summary>Provides data for the `System.Diagnostics.Contracts.Contract.ContractFailed` event.</summary>
  /// <param name="failureKind">One of the enumeration values that specifies the contract that failed.</param>
  /// <param name="message">The message for the event.</param>
  /// <param name="condition">The condition for the event.</param>
  /// <param name="originalException">The exception that caused the event.</param>
  public ContractFailedEventArgs(ContractFailureKind failureKind, string message, string condition, Exception originalException);

  /// <summary>Sets the `System.Diagnostics.Contracts.ContractFailedEventArgs.Handled` property to `true`.</summary>
  public void SetHandled();

  /// <summary>Sets the `System.Diagnostics.Contracts.ContractFailedEventArgs.Unwind` property to `true`.</summary>
  public void SetUnwind();
}
