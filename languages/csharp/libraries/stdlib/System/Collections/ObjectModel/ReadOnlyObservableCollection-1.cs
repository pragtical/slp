using System.Collections.ObjectModel;

/// <summary>Represents a read-only `System.Collections.ObjectModel.ObservableCollection`.</summary>
public class ReadOnlyObservableCollection<T> : ReadOnlyCollection<T> {

  /// <summary>Gets an empty `System.Collections.ObjectModel.ReadOnlyObservableCollection`.</summary>
  /// <returns>An empty `System.Collections.ObjectModel.ReadOnlyObservableCollection`.</returns>
  public static ReadOnlyObservableCollection<T> Empty { get; }

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ReadOnlyObservableCollection` class that serves as a wrapper around the specified `System.Collections.ObjectModel.ObservableCollection`.</summary>
  /// <param name="list">The `System.Collections.ObjectModel.ObservableCollection` with which to create this instance of the `System.Collections.ObjectModel.ReadOnlyObservableCollection` class.</param>
  /// <exception cref="T:System.ArgumentNullException">`list` is `null`.</exception>
  public ReadOnlyObservableCollection(ObservableCollection<T> list);
}
