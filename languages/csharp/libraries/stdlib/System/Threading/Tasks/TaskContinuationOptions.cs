using System.Threading.Tasks;

/// <summary>Specifies the behavior for a task that is created by using the `System.Threading.Tasks.Task.ContinueWith(System.Action{System.Threading.Tasks.Task},System.Threading.CancellationToken,System.Threading.Tasks.TaskContinuationOptions,System.Threading.Tasks.TaskScheduler)` or `System.Threading.Tasks.Task.ContinueWith(System.Action{System.Threading.Tasks.Task{}},System.Threading.Tasks.TaskContinuationOptions)` method.</summary>
public enum TaskContinuationOptions {

  /// <summary>When no continuation options are specified, specifies that default behavior should be used when executing a continuation. The continuation runs asynchronously when the antecedent task completes, regardless of the antecedent's final `System.Threading.Tasks.Task.Status` property value. If the continuation is a child task, it is created as a detached nested task.</summary>
  None,

  /// <summary>A hint to a `System.Threading.Tasks.TaskScheduler` to schedule task in the order in which they were scheduled, so that tasks scheduled sooner are more likely to run sooner, and tasks scheduled later are more likely to run later.</summary>
  PreferFairness,

  /// <summary>Specifies that a continuation will be a long-running, course-grained operation. It provides a hint to the `System.Threading.Tasks.TaskScheduler` that oversubscription may be warranted.</summary>
  LongRunning,

  /// <summary>Specifies that the continuation, if it is a child task, is attached to a parent in the task hierarchy. The continuation can be a child task only if its antecedent is also a child task. By default, a child task (that is, an inner task created by an outer task) executes independently of its parent. You can use the `System.Threading.Tasks.TaskContinuationOptions.AttachedToParent` option so that the parent and child tasks are synchronized. Note that if a parent task is configured with the `System.Threading.Tasks.TaskCreationOptions.DenyChildAttach` option, the `System.Threading.Tasks.TaskCreationOptions.AttachedToParent` option in the child task has no effect, and the child task will execute as a detached child task. For more information, see Attached and Detached Child Tasks.</summary>
  AttachedToParent,

  /// <summary>Specifies that any child task (that is, any nested inner task created by this continuation) that is created with the `System.Threading.Tasks.TaskCreationOptions.AttachedToParent` option and attempts to execute as an attached child task will not be able to attach to the parent task and will execute instead as a detached child task. For more information, see Attached and Detached Child Tasks.</summary>
  DenyChildAttach,

  /// <summary>Specifies that tasks created by the continuation by calling methods such as `System.Threading.Tasks.Task.Run(System.Action)` or `System.Threading.Tasks.Task.ContinueWith(System.Action{System.Threading.Tasks.Task})` see the default scheduler (`System.Threading.Tasks.TaskScheduler.Default`) rather than the scheduler on which this continuation is running as the current scheduler.</summary>
  HideScheduler,

  /// <summary>In the case of continuation cancellation, prevents completion of the continuation until the antecedent has completed.</summary>
  LazyCancellation,

  /// <summary>Specifies that the continuation task should be run asynchronously. This option has precedence over `System.Threading.Tasks.TaskContinuationOptions.ExecuteSynchronously`.</summary>
  RunContinuationsAsynchronously,

  /// <summary>Specifies that the continuation task should not be scheduled if its antecedent ran to completion. An antecedent runs to completion if its `System.Threading.Tasks.Task.Status` property upon completion is `System.Threading.Tasks.TaskStatus.RanToCompletion`. This option is not valid for multi-task continuations.</summary>
  NotOnRanToCompletion,

  /// <summary>Specifies that the continuation task should not be scheduled if its antecedent threw an unhandled exception. An antecedent throws an unhandled exception if its `System.Threading.Tasks.Task.Status` property upon completion is `System.Threading.Tasks.TaskStatus.Faulted`. This option is not valid for multi-task continuations.</summary>
  NotOnFaulted,

  /// <summary>Specifies that the continuation should be scheduled only if its antecedent was canceled. An antecedent is canceled if its `System.Threading.Tasks.Task.Status` property upon completion is `System.Threading.Tasks.TaskStatus.Canceled`. This option is not valid for multi-task continuations.</summary>
  OnlyOnCanceled,

  /// <summary>Specifies that the continuation task should not be scheduled if its antecedent was canceled. An antecedent is canceled if its `System.Threading.Tasks.Task.Status` property upon completion is `System.Threading.Tasks.TaskStatus.Canceled`. This option is not valid for multi-task continuations.</summary>
  NotOnCanceled,

  /// <summary>Specifies that the continuation task should be scheduled only if its antecedent threw an unhandled exception. An antecedent throws an unhandled exception if its `System.Threading.Tasks.Task.Status` property upon completion is `System.Threading.Tasks.TaskStatus.Faulted`. The `System.Threading.Tasks.TaskContinuationOptions.OnlyOnFaulted` option guarantees that the `System.Threading.Tasks.Task.Exception` property in the antecedent is not `null`. You can use that property to catch the exception and see which exception caused the task to fault. If you do not access the `System.Threading.Tasks.Task.Exception` property, the exception is unhandled. Also, if you attempt to access the `System.Threading.Tasks.Task.Result` property of a task that has been canceled or has faulted, a new exception is thrown. This option is not valid for multi-task continuations.</summary>
  OnlyOnFaulted,

  /// <summary>Specifies that the continuation should be scheduled only if its antecedent ran to completion. An antecedent runs to completion if its `System.Threading.Tasks.Task.Status` property upon completion is `System.Threading.Tasks.TaskStatus.RanToCompletion`. This option is not valid for multi-task continuations.</summary>
  OnlyOnRanToCompletion,

  /// <summary>Specifies that the continuation task should be executed synchronously. With this option specified, the continuation runs on the same thread that causes the antecedent task to transition into its final state. If the antecedent is already complete when the continuation is created, the continuation will run on the thread that creates the continuation. If the antecedent's `System.Threading.CancellationTokenSource` is disposed in a `finally` block (`Finally` in Visual Basic), a continuation with this option will run in that `finally` block. Only very short-running continuations should be executed synchronously. Because the task executes synchronously, there is no need to call a method such as `System.Threading.Tasks.Task.Wait` to ensure that the calling thread waits for the task to complete.</summary>
  ExecuteSynchronously,
}
