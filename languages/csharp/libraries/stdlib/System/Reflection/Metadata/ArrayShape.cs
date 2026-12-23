using System.Reflection.Metadata;

/// <summary>Represents the shape of an array type.</summary>
public struct ArrayShape {

  /// <summary>Gets the lower-bounds of all dimensions. Length may be smaller than rank, in which case the trailing dimensions have unspecified lower bounds.</summary>
  /// <returns>An array of lower-bounds.</returns>
  public ImmutableArray<int> LowerBounds { get; }

  /// <summary>Gets the number of dimensions in the array.</summary>
  /// <returns>The number of dimensions.</returns>
  public int Rank { get; }

  /// <summary>Gets the sizes of all dimensions.</summary>
  /// <returns>An array of sizes.</returns>
  public ImmutableArray<int> Sizes { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.ArrayShape` structure.</summary>
  /// <param name="rank">The number of dimensions in the array.</param>
  /// <param name="sizes">The size of each dimension.</param>
  /// <param name="lowerBounds">The lower-bound of each dimension.</param>
  public ArrayShape(int rank, ImmutableArray<int> sizes, ImmutableArray<int> lowerBounds);
}
