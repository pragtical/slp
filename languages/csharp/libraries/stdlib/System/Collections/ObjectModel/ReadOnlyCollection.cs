using System.Collections.ObjectModel;

/// <summary>Provides static methods for read-only collections.</summary>
public class ReadOnlyCollection {

  /// <summary>Creates a new `System.Collections.ObjectModel.ReadOnlyCollection` from the specified span of values. This method (simplifies collection initialization)[https://learn.microsoft.com/dotnet/csharp/language-reference/operators/collection-expressions] to create a new `System.Collections.ObjectModel.ReadOnlyCollection` with the specified values.</summary>
  /// <param name="values">The span of values to include in the collection.</param>
  /// <returns>A new `System.Collections.ObjectModel.ReadOnlyCollection` containing the specified values.</returns>
  public static ReadOnlyCollection<T> CreateCollection<T>(ReadOnlySpan<T> values);

  /// <summary>Creates a new `System.Collections.ObjectModel.ReadOnlySet` from the specified span of values. This method (simplifies collection initialization)[https://learn.microsoft.com/dotnet/csharp/language-reference/operators/collection-expressions] to create a new `System.Collections.ObjectModel.ReadOnlySet` with the specified values.</summary>
  /// <param name="values">The span of values to include in the collection.</param>
  /// <returns>A new `System.Collections.ObjectModel.ReadOnlySet` containing the specified values.</returns>
  public static ReadOnlySet<T> CreateSet<T>(ReadOnlySpan<T> values);
}
