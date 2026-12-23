using System.Linq;

/// <summary>Represents a sorted, parallel sequence.</summary>
public class OrderedParallelQuery<TSource> : ParallelQuery<TSource> {

  /// <summary>Returns an enumerator that iterates through the sequence.</summary>
  /// <returns>An enumerator that iterates through the sequence.</returns>
  public IEnumerator<TSource> GetEnumerator();
}
