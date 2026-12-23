using System.Data.SqlTypes;

/// <summary>All the `System.Data.SqlTypes` objects and structures implement the `INullable` interface.</summary>
public interface INullable {

  /// <summary>Indicates whether a structure is null. This property is read-only.</summary>
  /// <returns>`true` if the value of this object is null. Otherwise, `false`.</returns>
  public bool IsNull { get; }
}
