using System.Collections.Concurrent;

/// <summary>Represents a thread-safe first in-first out (FIFO) collection.</summary>
public class ConcurrentQueue<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Concurrent.ConcurrentQueue`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Concurrent.ConcurrentQueue`.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Collections.Concurrent.ConcurrentQueue` is empty.</summary>
  /// <returns>`true` if the `System.Collections.Concurrent.ConcurrentQueue` is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentQueue` class.</summary>
  public ConcurrentQueue();

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentQueue` class that contains elements copied from the specified collection.</summary>
  /// <param name="collection">The collection whose elements are copied to the new `System.Collections.Concurrent.ConcurrentQueue`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `collection` argument is null.</exception>
  public ConcurrentQueue(IEnumerable<T> collection);

  /// <summary>Removes all objects from the `System.Collections.Concurrent.ConcurrentQueue`.</summary>
  public void Clear();

  /// <summary>Copies the `System.Collections.Concurrent.ConcurrentQueue` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the `System.Collections.Concurrent.ConcurrentQueue`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` is equal to or greater than the length of the `array` -or- The number of elements in the source `System.Collections.Concurrent.ConcurrentQueue` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Adds an object to the end of the `System.Collections.Concurrent.ConcurrentQueue`.</summary>
  /// <param name="item">The object to add to the end of the `System.Collections.Concurrent.ConcurrentQueue`. The value can be a null reference (Nothing in Visual Basic) for reference types.</param>
  public void Enqueue(T item);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Concurrent.ConcurrentQueue`.</summary>
  /// <returns>An enumerator for the contents of the `System.Collections.Concurrent.ConcurrentQueue`.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Copies the elements stored in the `System.Collections.Concurrent.ConcurrentQueue` to a new array.</summary>
  /// <returns>A new array containing a snapshot of elements copied from the `System.Collections.Concurrent.ConcurrentQueue`.</returns>
  public T[] ToArray();

  /// <summary>Tries to remove and return the object at the beginning of the concurrent queue.</summary>
  /// <param name="result">When this method returns, if the operation was successful, `result` contains the object removed. If no object was available to be removed, the value is unspecified.</param>
  /// <returns>`true` if an element was removed and returned from the beginning of the `System.Collections.Concurrent.ConcurrentQueue` successfully; otherwise, `false`.</returns>
  public bool TryDequeue(out T result);

  /// <summary>Tries to return an object from the beginning of the `System.Collections.Concurrent.ConcurrentQueue` without removing it.</summary>
  /// <param name="result">When this method returns, `result` contains an object from the beginning of the `System.Collections.Concurrent.ConcurrentQueue` or an unspecified value if the operation failed.</param>
  /// <returns>`true` if an object was returned successfully; otherwise, `false`.</returns>
  public bool TryPeek(out T result);
}
