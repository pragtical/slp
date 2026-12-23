using System.Runtime.InteropServices;

/// <summary>Tracks outstanding handles and forces a garbage collection when the specified threshold is reached.</summary>
public class HandleCollector {

  /// <summary>Gets the number of handles collected.</summary>
  /// <returns>The number of handles collected.</returns>
  public int Count { get; }

  /// <summary>Gets a value that specifies the point at which collections should begin.</summary>
  /// <returns>A value that specifies the point at which collections should begin.</returns>
  public int InitialThreshold { get; }

  /// <summary>Gets a value that specifies the point at which collections must occur.</summary>
  /// <returns>A value that specifies the point at which collections must occur.</returns>
  public int MaximumThreshold { get; }

  /// <summary>Gets the name of a `System.Runtime.InteropServices.HandleCollector` object.</summary>
  /// <returns>This `System.Runtime.InteropServices.HandleCollector.Name` property allows you to name collectors that track handle types separately.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.HandleCollector` class using a name and a threshold at which to begin handle collection.</summary>
  /// <param name="name">A name for the collector. This parameter allows you to name collectors that track handle types separately.</param>
  /// <param name="initialThreshold">A value that specifies the point at which collections should begin.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `initialThreshold` parameter is less than 0.</exception>
  public HandleCollector(string name, int initialThreshold);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.HandleCollector` class using a name, a threshold at which to begin handle collection, and a threshold at which handle collection must occur.</summary>
  /// <param name="name">A name for the collector. This parameter allows you to name collectors that track handle types separately.</param>
  /// <param name="initialThreshold">A value that specifies the point at which collections should begin.</param>
  /// <param name="maximumThreshold">A value that specifies the point at which collections must occur. This should be set to the maximum number of available handles.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `initialThreshold` parameter is less than 0. -or- The `maximumThreshold` parameter is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">The `maximumThreshold` parameter is less than the `initialThreshold` parameter.</exception>
  public HandleCollector(string name, int initialThreshold, int maximumThreshold);

  /// <summary>Increments the current handle count.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Runtime.InteropServices.HandleCollector.Count` property is less than 0.</exception>
  public void Add();

  /// <summary>Decrements the current handle count.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Runtime.InteropServices.HandleCollector.Count` property is less than 0.</exception>
  public void Remove();
}
