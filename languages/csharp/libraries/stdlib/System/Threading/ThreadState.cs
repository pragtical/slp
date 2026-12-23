using System.Threading;

/// <summary>Specifies the execution states of a `System.Threading.Thread`.</summary>
public enum ThreadState {

  /// <summary>The thread has been started and not yet stopped.</summary>
  Running,

  /// <summary>The thread is being requested to stop. This is for internal use only.</summary>
  StopRequested,

  /// <summary>The thread is being requested to suspend.</summary>
  SuspendRequested,

  /// <summary>The thread is being executed as a background thread, as opposed to a foreground thread. This state is controlled by setting the `System.Threading.Thread.IsBackground` property.</summary>
  Background,

  /// <summary>The `System.Threading.Thread.Start` method has not been invoked on the thread.</summary>
  Unstarted,

  /// <summary>The thread has stopped.</summary>
  Stopped,

  /// <summary>The thread is blocked. This could be the result of calling `System.Threading.Thread.Sleep(System.Int32)` or `System.Threading.Thread.Join`, of requesting a lock - for example, by calling `System.Threading.Monitor.Enter(System.Object)` or `System.Threading.Monitor.Wait(System.Object,System.Int32,System.Boolean)` - or of waiting on a thread synchronization object such as `System.Threading.ManualResetEvent`.</summary>
  WaitSleepJoin,

  /// <summary>The thread has been suspended.</summary>
  Suspended,

  /// <summary>The `System.Threading.Thread.Abort(System.Object)` method has been invoked on the thread, but the thread has not yet received the pending `System.Threading.ThreadAbortException` that will attempt to terminate it.</summary>
  AbortRequested,

  /// <summary>The thread state includes `System.Threading.ThreadState.AbortRequested` and the thread is now dead, but its state has not yet changed to `System.Threading.ThreadState.Stopped`.</summary>
  Aborted,
}
