using System.Runtime.CompilerServices;

/// <summary>Represents a builder for asynchronous methods that return a task.</summary>
public struct AsyncTaskMethodBuilder {

  /// <summary>Gets the task for this builder.</summary>
  /// <exception cref="T:System.InvalidOperationException">The builder is not initialized.</exception>
  /// <returns>The task for this builder.</returns>
  public Task Task { get; }

  /// <summary>Schedules the state machine to proceed to the next action when the specified awaiter completes.</summary>
  /// <param name="awaiter">The awaiter.</param>
  /// <param name="stateMachine">The state machine.</param>
  public void AwaitOnCompleted<TAwaiter,TStateMachine>(ref TAwaiter awaiter, ref TStateMachine stateMachine);

  /// <summary>Schedules the state machine to proceed to the next action when the specified awaiter completes. This method can be called from partially trusted code.</summary>
  /// <param name="awaiter">The awaiter.</param>
  /// <param name="stateMachine">The state machine.</param>
  public void AwaitUnsafeOnCompleted<TAwaiter,TStateMachine>(ref TAwaiter awaiter, ref TStateMachine stateMachine);

  /// <summary>Creates an instance of the `System.Runtime.CompilerServices.AsyncTaskMethodBuilder` type.</summary>
  /// <returns>A new instance of the builder.</returns>
  public static AsyncTaskMethodBuilder Create();

  /// <summary>Marks the task as failed and binds the specified exception to the task.</summary>
  /// <param name="exception">The exception to bind to the task.</param>
  /// <exception cref="T:System.ArgumentNullException">`exception` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The task has already completed. -or- The builder is not initialized.</exception>
  public void SetException(Exception exception);

  /// <summary>Marks the task as successfully completed.</summary>
  /// <exception cref="T:System.InvalidOperationException">The task has already completed. -or- The builder is not initialized.</exception>
  public void SetResult();

  /// <summary>Associates the builder with the specified state machine.</summary>
  /// <param name="stateMachine">The state machine instance to associate with the builder.</param>
  /// <exception cref="T:System.ArgumentNullException">`stateMachine` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The state machine was previously set.</exception>
  public void SetStateMachine(IAsyncStateMachine stateMachine);

  /// <summary>Begins running the builder with the associated state machine.</summary>
  /// <param name="stateMachine">The state machine instance, passed by reference.</param>
  /// <exception cref="T:System.ArgumentNullException">`stateMachine` is `null`.</exception>
  public void Start<TStateMachine>(ref TStateMachine stateMachine);
}
