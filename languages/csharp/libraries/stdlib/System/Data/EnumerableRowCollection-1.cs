using System.Data;

/// <summary>Represents a collection of `System.Data.DataRow` objects returned from a query.</summary>
public class EnumerableRowCollection<TRow> : EnumerableRowCollection {

  /// <summary>Returns an enumerator for the collection of contained row objects.</summary>
  /// <returns>A strongly-typed `System.Collections.Generic.IEnumerator` that can be used to traverse the collection of `TRow` objects.</returns>
  public IEnumerator<TRow> GetEnumerator();
}
