using System.Runtime.CompilerServices;

/// <summary>Indicates whether a method is an asynchronous iterator.</summary>
public class AsyncIteratorStateMachineAttribute : StateMachineAttribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.AsyncIteratorStateMachineAttribute` class.</summary>
  /// <param name="stateMachineType">The type object for the underlying state machine type that's used to implement a state machine method.</param>
  public AsyncIteratorStateMachineAttribute(Type stateMachineType);
}
