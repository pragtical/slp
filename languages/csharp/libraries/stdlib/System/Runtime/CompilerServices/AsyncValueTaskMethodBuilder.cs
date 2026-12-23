using System.Runtime.CompilerServices;

/// <summary>Represents a builder for asynchronous methods that return a `System.Threading.Tasks.ValueTask`.</summary>
public struct AsyncValueTaskMethodBuilder {

  /// <summary>Gets the task for this builder.</summary>
  /// <returns>The task for this builder.</returns>
  public ValueTask Task { get; }

  /// <summary>Schedules the state machine to proceed to the next action when the specified awaiter completes.</summary>
  /// <param name="awaiter">The awaiter.</param>
  /// <param name="stateMachine">The state machine.</param>
  public void AwaitOnCompleted<TAwaiter,TStateMachine>(ref TAwaiter awaiter, ref TStateMachine stateMachine);

  /// <summary>Schedules the state machine to proceed to the next action when the specified awaiter completes.</summary>
  /// <param name="awaiter">The awaiter.</param>
  /// <param name="stateMachine">The state machine.</param>
  public void AwaitUnsafeOnCompleted<TAwaiter,TStateMachine>(ref TAwaiter awaiter, ref TStateMachine stateMachine);

  /// <summary>Creates an instance of the `System.Runtime.CompilerServices.AsyncValueTaskMethodBuilder` struct.</summary>
  /// <returns>The initialized instance.</returns>
  public static AsyncValueTaskMethodBuilder Create();

  /// <summary>Marks the task as failed and binds the specified exception to the task.</summary>
  /// <param name="exception">The exception to bind to the task.</param>
  public void SetException(Exception exception);

  /// <summary>Marks the task as successfully completed.</summary>
  public void SetResult();

  /// <summary>Associates the builder with the specified state machine.</summary>
  /// <param name="stateMachine">The state machine instance to associate with the builder.</param>
  public void SetStateMachine(IAsyncStateMachine stateMachine);

  /// <summary>Begins running the builder with the associated state machine.</summary>
  /// <param name="stateMachine">The state machine instance, passed by reference.</param>
  public void Start<TStateMachine>(ref TStateMachine stateMachine);
}
