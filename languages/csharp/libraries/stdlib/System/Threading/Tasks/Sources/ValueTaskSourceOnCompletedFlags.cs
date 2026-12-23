using System.Threading.Tasks.Sources;

/// <summary>Provides flags passed from `System.Threading.Tasks.ValueTask` and `System.Threading.Tasks.ValueTask` to the `OnCompleted` method to control the behavior of a continuation.</summary>
public enum ValueTaskSourceOnCompletedFlags {

  /// <summary>No requirements are placed on how the continuation is invoked.</summary>
  None,

  /// <summary>`OnCompleted` should capture the current scheduling context (the `System.Threading.SynchronizationContext`) and use it when queueing the continuation for execution. If this flag is not set, the implementation may choose to execute the continuation in an arbitrary location.</summary>
  UseSchedulingContext,

  /// <summary>`OnCompleted` should capture the current `System.Threading.ExecutionContext` and use it to run the continuation.</summary>
  FlowExecutionContext,
}
