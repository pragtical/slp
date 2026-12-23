using System.Buffers;

/// <summary>Identifies the owner of a block of memory who is responsible for disposing of the underlying memory appropriately.</summary>
public interface IMemoryOwner<T> {

  /// <summary>Gets the memory belonging to this owner.</summary>
  /// <returns>The memory belonging to this owner.</returns>
  public Memory<T> Memory { get; }
}
