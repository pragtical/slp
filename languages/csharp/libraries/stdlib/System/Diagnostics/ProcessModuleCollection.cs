using System.Diagnostics;

/// <summary>Provides a strongly typed collection of `System.Diagnostics.ProcessModule` objects.</summary>
public class ProcessModuleCollection : ReadOnlyCollectionBase {

  /// <summary>Gets an index for iterating over the set of process modules.</summary>
  /// <param name="index">The zero-based index value of the module in the collection.</param>
  /// <returns>A `System.Diagnostics.ProcessModule` that indexes the modules in the collection.</returns>
  public ProcessModule Item { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.ProcessModuleCollection` class, using the specified array of `System.Diagnostics.ProcessModule` instances.</summary>
  /// <param name="processModules">An array of `System.Diagnostics.ProcessModule` instances with which to initialize this `System.Diagnostics.ProcessModuleCollection` instance.</param>
  public ProcessModuleCollection(ProcessModule[] processModules);

  /// <summary>Determines whether the specified process module exists in the collection.</summary>
  /// <param name="module">A `System.Diagnostics.ProcessModule` instance that indicates the module to find in this collection.</param>
  /// <returns>`true` if the module exists in the collection; otherwise, `false`.</returns>
  public bool Contains(ProcessModule module);

  /// <summary>Copies an array of `System.Diagnostics.ProcessModule` instances to the collection, at the specified index.</summary>
  /// <param name="array">An array of `System.Diagnostics.ProcessModule` instances to add to the collection.</param>
  /// <param name="index">The location at which to add the new instances.</param>
  public void CopyTo(ProcessModule[] array, int index);

  /// <summary>Provides the location of a specified module within the collection.</summary>
  /// <param name="module">The `System.Diagnostics.ProcessModule` whose index is retrieved.</param>
  /// <returns>The zero-based index that defines the location of the module within the `System.Diagnostics.ProcessModuleCollection`.</returns>
  public int IndexOf(ProcessModule module);
}
