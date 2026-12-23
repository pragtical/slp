using System.Data;

/// <summary>Contains the extension methods for the `System.Data.TypedTableBase` class.</summary>
public class TypedTableBaseExtensions {

  /// <summary>Enumerates the data row elements of the `System.Data.TypedTableBase` and returns an `System.Data.EnumerableRowCollection` object, where the generic parameter `T` is `System.Data.DataRow`. This object can be used in a LINQ expression or method query.</summary>
  /// <param name="source">The source `System.Data.TypedTableBase` to make enumerable.</param>
  /// <returns>An `System.Data.EnumerableRowCollection` object, where the generic parameter `T` is `System.Data.DataRow`.</returns>
  public static EnumerableRowCollection<TRow> AsEnumerable<TRow>(TypedTableBase<TRow> source);

  /// <summary>Returns the element at a specified row in a sequence or a default value if the row is out of range.</summary>
  /// <param name="source">An enumerable object to return an element from.</param>
  /// <param name="index">The zero-based index of the element to retrieve.</param>
  /// <returns>The element at a specified row in a sequence.</returns>
  public static TRow ElementAtOrDefault<TRow>(TypedTableBase<TRow> source, int index);

  /// <summary>Sorts the rows of a `System.Data.TypedTableBase` in descending order according to the specified key.</summary>
  /// <param name="source">A `System.Data.TypedTableBase` that contains the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderByDescending<TRow,TKey>(TypedTableBase<TRow> source, Func<TRow,TKey> keySelector);

  /// <summary>Sorts the rows of a `System.Data.TypedTableBase` in descending order according to the specified key and comparer.</summary>
  /// <param name="source">A `System.Data.TypedTableBase` that contains the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key and comparer.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderByDescending<TRow,TKey>(TypedTableBase<TRow> source, Func<TRow,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts the rows of a `System.Data.TypedTableBase` in ascending order according to the specified key.</summary>
  /// <param name="source">A `System.Data.TypedTableBase` that contains the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderBy<TRow,TKey>(TypedTableBase<TRow> source, Func<TRow,TKey> keySelector);

  /// <summary>Sorts the rows of a `System.Data.TypedTableBase` in ascending order according to the specified key and comparer.</summary>
  /// <param name="source">A `System.Data.TypedTableBase` that contains the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key and comparer.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderBy<TRow,TKey>(TypedTableBase<TRow> source, Func<TRow,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Projects each element of a `System.Data.TypedTableBase` into a new form.</summary>
  /// <param name="source">A `System.Data.TypedTableBase` that contains the `System.Data.DataRow` elements to invoke a transformation function upon.</param>
  /// <param name="selector">A transformation function to apply to each element.</param>
  /// <returns>An `System.Data.EnumerableRowCollection` whose elements are the result of invoking the transformation function on each element of `source`.</returns>
  public static EnumerableRowCollection<S> Select<TRow,S>(TypedTableBase<TRow> source, Func<TRow,S> selector);

  /// <summary>Filters a sequence of rows based on the specified predicate.</summary>
  /// <param name="source">A `System.Data.TypedTableBase` that contains the `System.Data.DataRow` elements to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` that contains rows from the input sequence that satisfy the condition.</returns>
  public static EnumerableRowCollection<TRow> Where<TRow>(TypedTableBase<TRow> source, Func<TRow,bool> predicate);
}
