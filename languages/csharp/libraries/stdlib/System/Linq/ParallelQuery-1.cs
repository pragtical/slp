using System.Linq;

/// <summary>Represents a parallel sequence.</summary>
public class ParallelQuery<TSource> : ParallelQuery {

  /// <summary>Returns an enumerator that iterates through the sequence.</summary>
  /// <returns>An enumerator that iterates through the sequence.</returns>
  public IEnumerator<TSource> GetEnumerator();
}
