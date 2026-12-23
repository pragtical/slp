using System.Threading.Tasks.Dataflow;

/// <summary>Provides options used to configure a link between dataflow blocks.</summary>
public class DataflowLinkOptions {

  /// <summary>Gets or sets whether the link should be appended to the source's list of links, or whether it should be prepended.</summary>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool Append { get; set; }

  /// <summary>Gets or sets the maximum number of messages that may be consumed across the link.</summary>
  /// <returns>Returns `System.Int32`.</returns>
  public int MaxMessages { get; set; }

  /// <summary>Gets or sets whether the linked target will have completion and faulting notification propagated to it automatically.</summary>
  /// <returns>Returns `System.Boolean`.</returns>
  public bool PropagateCompletion { get; set; }

  /// <summary>Initializes the `System.Threading.Tasks.Dataflow.DataflowLinkOptions`.</summary>
  public DataflowLinkOptions();
}
