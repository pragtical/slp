using System.Runtime.CompilerServices;

/// <summary>Indicates whether a method is marked with either the Async or async modifier.</summary>
public class AsyncStateMachineAttribute : StateMachineAttribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.AsyncStateMachineAttribute` class.</summary>
  /// <param name="stateMachineType">The type object for the underlying state machine type that's used to implement a state machine method.</param>
  public AsyncStateMachineAttribute(Type stateMachineType);
}
