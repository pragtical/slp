using System.Data;

/// <summary>Compares two `System.Data.DataRow` objects for equivalence by using value-based comparison.</summary>
public class DataRowComparer<TRow> {

  /// <summary>Gets a singleton instance of `System.Data.DataRowComparer`. This property is read-only.</summary>
  /// <returns>An instance of a `System.Data.DataRowComparer`.</returns>
  public static DataRowComparer<TRow> Default { get; }

  /// <summary>Compares two `System.Data.DataRow` objects by using a column-by-column, value-based comparison.</summary>
  /// <param name="leftRow">The first `System.Data.DataRow` object to compare.</param>
  /// <param name="rightRow">The second `System.Data.DataRow` object to compare.</param>
  /// <exception cref="T:System.ArgumentNullException">One or both of the source `System.Data.DataRow` objects are `null`.</exception>
  /// <returns>`true` if the two `System.Data.DataRow` objects have ordered sets of column values that are equal; otherwise, `false`.</returns>
  public bool Equals(TRow leftRow, TRow rightRow);

  /// <summary>Returns a hash code for the specified `System.Data.DataRow` object.</summary>
  /// <param name="row">The `System.Data.DataRow` to compute the hash code from.</param>
  /// <exception cref="T:System.ArgumentException">The source `System.Data.DataRow` objects does not belong to a `System.Data.DataTable`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The source `System.Data.DataRow` objects is `null`.</exception>
  /// <returns>An `System.Int32` value representing the hash code of the row.</returns>
  public int GetHashCode(TRow row);
}
