using System.Reflection.Metadata.Ecma335;

/// <summary>Use `ArrayShapeEncoder` from `System.Reflection.Metadata.Ecma335.ArrayShapeEncoder`.</summary>
public struct ArrayShapeEncoder {

  /// <summary>Access the `BlobBuilder` property `ArrayShapeEncoder.Builder`.</summary>
  public BlobBuilder Builder { get; }

  /// <summary>Call `new ArrayShapeEncoder(builder)`.</summary>
  public ArrayShapeEncoder(BlobBuilder builder);

  /// <summary>Encodes array shape.</summary>
  /// <param name="rank">The number of dimensions in the array (shall be 1 or more).</param>
  /// <param name="sizes">Dimension sizes. The array may be shorter than `rank` but not longer.</param>
  /// <param name="lowerBounds">Dimension lower bounds, or default(`System.Collections.Immutable.ImmutableArray`) to set all `rank` lower bounds to 0. The array may be shorter than `rank` but not longer.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`rank` is outside of range [1, 0xffff], smaller than `sizes.Length`, or smaller than `lowerBounds.Length`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sizes` is `null`.</exception>
  public void Shape(int rank, ImmutableArray<int> sizes, ImmutableArray<int> lowerBounds);
}
