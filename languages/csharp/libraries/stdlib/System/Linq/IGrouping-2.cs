using System.Linq;

/// <summary>Represents a collection of objects that have a common key.</summary>
public interface IGrouping<TKey,TElement> {

  /// <summary>Gets the key of the `System.Linq.IGrouping`.</summary>
  /// <returns>The key of the `System.Linq.IGrouping`.</returns>
  public TKey Key { get; }
}
