using System.Threading.Tasks.Dataflow;

/// <summary>Provides options used to configure the processing performed by dataflow blocks.</summary>
public class DataflowBlockOptions {

  /// <summary>A constant used to specify an unlimited quantity for `System.Threading.Tasks.Dataflow.DataflowBlockOptions` members that provide an upper bound. This field is constant.</summary>
  public const int Unbounded;

  /// <summary>Gets or sets the maximum number of messages that may be buffered by the block.</summary>
  /// <returns>The maximum number of messages. The default is -1, which indicates an unlimited number of messages.</returns>
  public int BoundedCapacity { get; set; }

  /// <summary>Gets or sets the `System.Threading.CancellationToken` to monitor for cancellation requests.</summary>
  /// <returns>The token.</returns>
  public CancellationToken CancellationToken { get; set; }

  /// <summary>Gets or sets a value that indicates whether ordered processing should be enforced on a block's handling of messages.</summary>
  /// <returns>`true` if ordered processing should be enforced; otherwise, `false`. The default value is `true`.</returns>
  public bool EnsureOrdered { get; set; }

  /// <summary>Gets or sets the maximum number of messages that may be processed per task.</summary>
  /// <returns>The maximum number of messages. The default is -1, which indicates an unlimited number of messages.</returns>
  public int MaxMessagesPerTask { get; set; }

  /// <summary>Gets or sets the format string to use when a block is queried for its name.</summary>
  /// <returns>The format string to use when a block is queried for its name.</returns>
  public string NameFormat { get; set; }

  /// <summary>Gets or sets the `System.Threading.Tasks.TaskScheduler` to use for scheduling tasks.</summary>
  /// <returns>The task scheduler.</returns>
  public TaskScheduler TaskScheduler { get; set; }

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.DataflowBlockOptions`.</summary>
  public DataflowBlockOptions();
}
