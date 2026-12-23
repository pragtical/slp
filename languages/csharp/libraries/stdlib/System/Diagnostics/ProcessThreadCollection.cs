using System.Diagnostics;

/// <summary>Provides a strongly typed collection of `System.Diagnostics.ProcessThread` objects.</summary>
public class ProcessThreadCollection : ReadOnlyCollectionBase {

  /// <summary>Gets an index for iterating over the set of process threads.</summary>
  /// <param name="index">The zero-based index value of the thread in the collection.</param>
  /// <returns>A `System.Diagnostics.ProcessThread` that indexes the threads in the collection.</returns>
  public ProcessThread Item { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.ProcessThreadCollection` class, using the specified array of `System.Diagnostics.ProcessThread` instances.</summary>
  /// <param name="processThreads">An array of `System.Diagnostics.ProcessThread` instances with which to initialize this `System.Diagnostics.ProcessThreadCollection` instance.</param>
  public ProcessThreadCollection(ProcessThread[] processThreads);

  /// <summary>Appends a process thread to the collection.</summary>
  /// <param name="thread">The thread to add to the collection.</param>
  /// <returns>The zero-based index of the thread in the collection.</returns>
  public int Add(ProcessThread thread);

  /// <summary>Determines whether the specified process thread exists in the collection.</summary>
  /// <param name="thread">A `System.Diagnostics.ProcessThread` instance that indicates the thread to find in this collection.</param>
  /// <returns>`true` if the thread exists in the collection; otherwise, `false`.</returns>
  public bool Contains(ProcessThread thread);

  /// <summary>Copies an array of `System.Diagnostics.ProcessThread` instances to the collection, at the specified index.</summary>
  /// <param name="array">An array of `System.Diagnostics.ProcessThread` instances to add to the collection.</param>
  /// <param name="index">The location at which to add the new instances.</param>
  public void CopyTo(ProcessThread[] array, int index);

  /// <summary>Provides the location of a specified thread within the collection.</summary>
  /// <param name="thread">The `System.Diagnostics.ProcessThread` whose index is retrieved.</param>
  /// <returns>The zero-based index that defines the location of the thread within the `System.Diagnostics.ProcessThreadCollection`.</returns>
  public int IndexOf(ProcessThread thread);

  /// <summary>Inserts a process thread at the specified location in the collection.</summary>
  /// <param name="index">The zero-based index indicating the location at which to insert the thread.</param>
  /// <param name="thread">The thread to insert into the collection.</param>
  public void Insert(int index, ProcessThread thread);

  /// <summary>Deletes a process thread from the collection.</summary>
  /// <param name="thread">The thread to remove from the collection.</param>
  public void Remove(ProcessThread thread);
}
