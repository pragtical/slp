using System.Threading.Tasks.Dataflow;

/// <summary>Provides options used to configure the processing performed by dataflow blocks that process each message through the invocation of a user-provided delegate. These are dataflow blocks such as `System.Threading.Tasks.Dataflow.ActionBlock` and `System.Threading.Tasks.Dataflow.TransformBlock`.</summary>
public class ExecutionDataflowBlockOptions : DataflowBlockOptions {

  /// <summary>Gets the maximum number of messages that may be processed by the block concurrently.</summary>
  /// <returns>The maximum number of messages.</returns>
  public int MaxDegreeOfParallelism { get; set; }

  /// <summary>Gets whether code using the dataflow block is constrained to one producer at a time.</summary>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool SingleProducerConstrained { get; set; }

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.ExecutionDataflowBlockOptions`.</summary>
  public ExecutionDataflowBlockOptions();
}
