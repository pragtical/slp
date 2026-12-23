using System.Data;

/// <summary>Defines the extension methods to the `System.Data.DataTable` class. `System.Data.DataTableExtensions` is a static class.</summary>
public class DataTableExtensions {

  /// <summary>Creates and returns a LINQ-enabled `System.Data.DataView` object.</summary>
  /// <param name="table">The source `System.Data.DataTable` from which the LINQ-enabled `System.Data.DataView` is created.</param>
  /// <returns>A LINQ-enabled `System.Data.DataView` object.</returns>
  public static DataView AsDataView(DataTable table);

  /// <summary>Creates and returns a LINQ-enabled `System.Data.DataView` object representing the LINQ to DataSet query.</summary>
  /// <param name="source">The source LINQ to DataSet query from which the LINQ-enabled `System.Data.DataView` is created.</param>
  /// <returns>A LINQ-enabled `System.Data.DataView` object.</returns>
  public static DataView AsDataView<T>(EnumerableRowCollection<T> source);

  /// <summary>Returns an `System.Collections.Generic.IEnumerable` object, where the generic parameter `T` is `System.Data.DataRow`. This object can be used in a LINQ expression or method query.</summary>
  /// <param name="source">The source `System.Data.DataTable` to make enumerable.</param>
  /// <exception cref="T:System.ArgumentNullException">The source `System.Data.DataTable` is `null`.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` object, where the generic parameter `T` is `System.Data.DataRow`.</returns>
  public static EnumerableRowCollection<DataRow> AsEnumerable(DataTable source);

  /// <summary>Returns a `System.Data.DataTable` that contains copies of the `System.Data.DataRow` objects, given an input `System.Collections.Generic.IEnumerable` object where the generic parameter `T` is `System.Data.DataRow`.</summary>
  /// <param name="source">The source `System.Collections.Generic.IEnumerable` sequence.</param>
  /// <exception cref="T:System.ArgumentNullException">The source `System.Collections.Generic.IEnumerable` sequence is `null` and a new table cannot be created.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Data.DataRow` in the source sequence has a state of `System.Data.DataRowState.Deleted`. The source sequence does not contain any `System.Data.DataRow` objects. A `System.Data.DataRow` in the source sequence is `null`.</exception>
  /// <returns>A `System.Data.DataTable` that contains the input sequence as the type of `System.Data.DataRow` objects.</returns>
  public static DataTable CopyToDataTable<T>(IEnumerable<T> source);

  /// <summary>Copies `System.Data.DataRow` objects to the specified `System.Data.DataTable`, given an input `System.Collections.Generic.IEnumerable` object where the generic parameter `T` is `System.Data.DataRow`.</summary>
  /// <param name="source">The source `System.Collections.Generic.IEnumerable` sequence.</param>
  /// <param name="table">The destination `System.Data.DataTable`.</param>
  /// <param name="options">A `System.Data.LoadOption` enumeration that specifies the `System.Data.DataTable` load options.</param>
  /// <exception cref="T:System.ArgumentException">The copied `System.Data.DataRow` objects do not fit the schema of the destination `System.Data.DataTable`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The source `System.Collections.Generic.IEnumerable` sequence is `null` or the destination `System.Data.DataTable` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Data.DataRow` in the source sequence has a state of `System.Data.DataRowState.Deleted`. The source sequence does not contain any `System.Data.DataRow` objects. A `System.Data.DataRow` in the source sequence is `null`.</exception>
  public static void CopyToDataTable<T>(IEnumerable<T> source, DataTable table, LoadOption options);

  /// <summary>Copies `System.Data.DataRow` objects to the specified `System.Data.DataTable`, given an input `System.Collections.Generic.IEnumerable` object where the generic parameter `T` is `System.Data.DataRow`.</summary>
  /// <param name="source">The source `System.Collections.Generic.IEnumerable` sequence.</param>
  /// <param name="table">The destination `System.Data.DataTable`.</param>
  /// <param name="options">A `System.Data.LoadOption` enumeration that specifies the `System.Data.DataTable` load options.</param>
  /// <param name="errorHandler">A `System.Data.FillErrorEventHandler` delegate that represents the method that will handle an error.</param>
  /// <exception cref="T:System.ArgumentException">The copied `System.Data.DataRow` objects do not fit the schema of the destination `System.Data.DataTable`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The source `System.Collections.Generic.IEnumerable` sequence is `null` or the destination `System.Data.DataTable` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A `System.Data.DataRow` in the source sequence has a state of `System.Data.DataRowState.Deleted`. -or- The source sequence does not contain any `System.Data.DataRow` objects. -or- A `System.Data.DataRow` in the source sequence is `null`.</exception>
  public static void CopyToDataTable<T>(IEnumerable<T> source, DataTable table, LoadOption options, FillErrorEventHandler errorHandler);
}
