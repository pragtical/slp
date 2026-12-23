using System.Data;

/// <summary>Returns a singleton instance of the `System.Data.DataRowComparer` class.</summary>
public class DataRowComparer {

  /// <summary>Gets a singleton instance of `System.Data.DataRowComparer`. This property is read-only.</summary>
  /// <returns>An instance of a `System.Data.DataRowComparer`.</returns>
  public static DataRowComparer<DataRow> Default { get; }
}
