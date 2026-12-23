using System.Collections.Concurrent;

/// <summary>Represents a thread-safe, unordered collection of objects.</summary>
public class ConcurrentBag<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Concurrent.ConcurrentBag`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Concurrent.ConcurrentBag`.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Collections.Concurrent.ConcurrentBag` is empty.</summary>
  /// <returns>`true` if the `System.Collections.Concurrent.ConcurrentBag` is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentBag` class.</summary>
  public ConcurrentBag();

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentBag` class that contains elements copied from the specified collection.</summary>
  /// <param name="collection">The collection whose elements are copied to the new `System.Collections.Concurrent.ConcurrentBag`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is a null reference (Nothing in Visual Basic).</exception>
  public ConcurrentBag(IEnumerable<T> collection);

  /// <summary>Adds an object to the `System.Collections.Concurrent.ConcurrentBag`.</summary>
  /// <param name="item">The object to be added to the `System.Collections.Concurrent.ConcurrentBag`. The value can be a null reference (Nothing in Visual Basic) for reference types.</param>
  public void Add(T item);

  /// <summary>Removes all values from the `System.Collections.Concurrent.ConcurrentBag`.</summary>
  public void Clear();

  /// <summary>Copies the `System.Collections.Concurrent.ConcurrentBag` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the `System.Collections.Concurrent.ConcurrentBag`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` is equal to or greater than the length of the `array` -or- the number of elements in the source `System.Collections.Concurrent.ConcurrentBag` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Concurrent.ConcurrentBag`.</summary>
  /// <returns>An enumerator for the contents of the `System.Collections.Concurrent.ConcurrentBag`.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Copies the `System.Collections.Concurrent.ConcurrentBag` elements to a new array.</summary>
  /// <returns>A new array containing a snapshot of elements copied from the `System.Collections.Concurrent.ConcurrentBag`.</returns>
  public T[] ToArray();

  /// <summary>Attempts to return an object from the `System.Collections.Concurrent.ConcurrentBag` without removing it.</summary>
  /// <param name="result">When this method returns, `result` contains an object from the `System.Collections.Concurrent.ConcurrentBag` or the default value of `T` if the operation failed.</param>
  /// <returns>`true` if an object was returned successfully; otherwise, `false`.</returns>
  public bool TryPeek(out T result);

  /// <summary>Attempts to remove and return an object from the `System.Collections.Concurrent.ConcurrentBag`.</summary>
  /// <param name="result">When this method returns, `result` contains the object removed from the `System.Collections.Concurrent.ConcurrentBag` or the default value of `T` if the bag is empty.</param>
  /// <returns>`true` if an object was removed successfully; otherwise, `false`.</returns>
  public bool TryTake(out T result);
}
