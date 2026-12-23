using System.Threading.Tasks.Dataflow;

/// <summary>Provides a container of data attributes for passing between dataflow blocks.</summary>
public struct DataflowMessageHeader {

  /// <summary>Gets the ID of the message within the source.</summary>
  /// <returns>The ID contained in the `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instance.</returns>
  public long Id { get; }

  /// <summary>Gets the validity of the message.</summary>
  /// <returns>`true` if the ID of the message is different from 0. `false` if the ID of the message is 0.</returns>
  public bool IsValid { get; }

  /// <summary>Initializes a new `System.Threading.Tasks.Dataflow.DataflowMessageHeader` with the specified attributes.</summary>
  /// <param name="id">The ID of the message. Must be unique within the originating source block. It does not need to be globally unique.</param>
  public DataflowMessageHeader(long id);

  /// <summary>Checks boxed `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instances for equality by ID.</summary>
  /// <param name="obj">A boxed `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instance.</param>
  /// <returns>`true` if the instances are equal; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Checks two `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instances for equality by ID without boxing.</summary>
  /// <param name="other">Another `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instance.</param>
  /// <returns>`true` if the instances are equal; otherwise, `false`.</returns>
  public bool Equals(DataflowMessageHeader other);

  /// <summary>Generates a hash code for the `System.Threading.Tasks.Dataflow.DataflowMessageHeader` instance.</summary>
  /// <returns>The hash code.</returns>
  public int GetHashCode();
}
