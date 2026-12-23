using System.Reflection.Metadata;

/// <summary>Use `ISZArrayTypeProvider` from `System.Reflection.Metadata.ISZArrayTypeProvider`1`.</summary>
public interface ISZArrayTypeProvider<TType> {

  /// <summary>Gets the type symbol for a single-dimensional array of the given element type with a lower bounds of zero.</summary>
  /// <returns>A `TType` instance.</returns>
  public TType GetSZArrayType(TType elementType);
}
