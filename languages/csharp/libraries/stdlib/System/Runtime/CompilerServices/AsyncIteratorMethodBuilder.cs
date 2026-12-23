using System.Runtime.CompilerServices;

/// <summary>Represents a builder for asynchronous iterators.</summary>
public struct AsyncIteratorMethodBuilder {

  /// <summary>Schedules the state machine to proceed to the next action when the specified awaiter completes.</summary>
  /// <param name="awaiter">The awaiter.</param>
  /// <param name="stateMachine">The state machine.</param>
  public void AwaitOnCompleted<TAwaiter,TStateMachine>(ref TAwaiter awaiter, ref TStateMachine stateMachine);

  /// <summary>Schedules the state machine to proceed to the next action when the specified awaiter completes.</summary>
  /// <param name="awaiter">The awaiter.</param>
  /// <param name="stateMachine">The state machine.</param>
  public void AwaitUnsafeOnCompleted<TAwaiter,TStateMachine>(ref TAwaiter awaiter, ref TStateMachine stateMachine);

  /// <summary>Marks iteration as being completed, whether successfully or otherwise.</summary>
  public void Complete();

  /// <summary>Creates an instance of the `System.Runtime.CompilerServices.AsyncIteratorMethodBuilder` struct.</summary>
  /// <returns>The initialized instance.</returns>
  public static AsyncIteratorMethodBuilder Create();

  /// <summary>Invokes `System.Runtime.CompilerServices.IAsyncStateMachine.MoveNext` on the state machine while guarding the `System.Threading.ExecutionContext`.</summary>
  /// <param name="stateMachine">The state machine instance, passed by reference.</param>
  public void MoveNext<TStateMachine>(ref TStateMachine stateMachine);
}
