using System.Data;

/// <summary>Contains the extension methods for the data row collection classes.</summary>
public class EnumerableRowCollectionExtensions {

  /// <summary>Converts the elements of an `System.Data.EnumerableRowCollection` to the specified type.</summary>
  /// <param name="source">The `System.Data.EnumerableRowCollection` that contains the elements to be converted.</param>
  /// <exception cref="T:System.ArgumentNullException">`source` is `null`.</exception>
  /// <exception cref="T:System.InvalidCastException">An element in the sequence cannot be cast to type `TResult`.</exception>
  /// <returns>An `System.Data.EnumerableRowCollection` that contains each element of the source sequence converted to the specified type.</returns>
  public static EnumerableRowCollection<TResult> Cast<TResult>(EnumerableRowCollection source);

  /// <summary>Sorts the rows of a `System.Data.EnumerableRowCollection` in descending order according to the specified key.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderByDescending<TRow,TKey>(EnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector);

  /// <summary>Sorts the rows of a `System.Data.EnumerableRowCollection` in descending order according to the specified key and comparer.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key and comparer.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderByDescending<TRow,TKey>(EnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Sorts the rows of a `System.Data.EnumerableRowCollection` in ascending order according to the specified key.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderBy<TRow,TKey>(EnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector);

  /// <summary>Sorts the rows of a `System.Data.EnumerableRowCollection` in ascending order according to the specified key and comparer.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key and comparer.</returns>
  public static OrderedEnumerableRowCollection<TRow> OrderBy<TRow,TKey>(EnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Projects each element of an `System.Data.EnumerableRowCollection` into a new form.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to invoke a transform function upon.</param>
  /// <param name="selector">A transform function to apply to each element.</param>
  /// <returns>An `System.Data.EnumerableRowCollection` whose elements are the result of invoking the transform function on each element of `source`.</returns>
  public static EnumerableRowCollection<S> Select<TRow,S>(EnumerableRowCollection<TRow> source, Func<TRow,S> selector);

  /// <summary>Performs a secondary ordering of the rows of a `System.Data.EnumerableRowCollection` in descending order according to the specified key.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key.</returns>
  public static OrderedEnumerableRowCollection<TRow> ThenByDescending<TRow,TKey>(OrderedEnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector);

  /// <summary>Performs a secondary ordering of the rows of a `System.Data.EnumerableRowCollection` in descending order according to the specified key and comparer.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key and comparer.</returns>
  public static OrderedEnumerableRowCollection<TRow> ThenByDescending<TRow,TKey>(OrderedEnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Performs a secondary ordering of the rows of a `System.Data.EnumerableRowCollection` in ascending order according to the specified key.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key.</returns>
  public static OrderedEnumerableRowCollection<TRow> ThenBy<TRow,TKey>(OrderedEnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector);

  /// <summary>Performs a secondary ordering of the rows of a `System.Data.EnumerableRowCollection` in ascending order according to the specified key and comparer.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to be ordered.</param>
  /// <param name="keySelector">A function to extract a key from an element.</param>
  /// <param name="comparer">An `System.Collections.Generic.IComparer` to compare keys.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` whose elements are sorted by the specified key and comparer.</returns>
  public static OrderedEnumerableRowCollection<TRow> ThenBy<TRow,TKey>(OrderedEnumerableRowCollection<TRow> source, Func<TRow,TKey> keySelector, IComparer<TKey> comparer);

  /// <summary>Filters a sequence of rows based on the specified predicate.</summary>
  /// <param name="source">An `System.Data.EnumerableRowCollection` containing the `System.Data.DataRow` elements to filter.</param>
  /// <param name="predicate">A function to test each element for a condition.</param>
  /// <returns>An `System.Data.OrderedEnumerableRowCollection` that contains rows from the input sequence that satisfy the condition.</returns>
  public static EnumerableRowCollection<TRow> Where<TRow>(EnumerableRowCollection<TRow> source, Func<TRow,bool> predicate);
}
