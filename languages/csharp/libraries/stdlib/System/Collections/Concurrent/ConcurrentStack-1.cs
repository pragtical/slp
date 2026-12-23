using System.Collections.Concurrent;

/// <summary>Represents a thread-safe last in-first out (LIFO) collection.</summary>
public class ConcurrentStack<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Concurrent.ConcurrentStack`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Concurrent.ConcurrentStack`.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the `System.Collections.Concurrent.ConcurrentStack` is empty.</summary>
  /// <returns>`true` if the `System.Collections.Concurrent.ConcurrentStack` is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentStack` class.</summary>
  public ConcurrentStack();

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.ConcurrentStack` class that contains elements copied from the specified collection.</summary>
  /// <param name="collection">The collection whose elements are copied to the new `System.Collections.Concurrent.ConcurrentStack`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `collection` argument is null.</exception>
  public ConcurrentStack(IEnumerable<T> collection);

  /// <summary>Removes all objects from the `System.Collections.Concurrent.ConcurrentStack`.</summary>
  public void Clear();

  /// <summary>Copies the `System.Collections.Concurrent.ConcurrentStack` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the `System.Collections.Concurrent.ConcurrentStack`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` is equal to or greater than the length of the `array` -or- The number of elements in the source `System.Collections.Concurrent.ConcurrentStack` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Concurrent.ConcurrentStack`.</summary>
  /// <returns>An enumerator for the `System.Collections.Concurrent.ConcurrentStack`.</returns>
  public IEnumerator<T> GetEnumerator();

  /// <summary>Inserts an object at the top of the `System.Collections.Concurrent.ConcurrentStack`.</summary>
  /// <param name="item">The object to push onto the `System.Collections.Concurrent.ConcurrentStack`. The value can be a null reference (Nothing in Visual Basic) for reference types.</param>
  public void Push(T item);

  /// <summary>Inserts multiple objects at the top of the `System.Collections.Concurrent.ConcurrentStack` atomically.</summary>
  /// <param name="items">The objects to push onto the `System.Collections.Concurrent.ConcurrentStack`.</param>
  /// <exception cref="T:System.ArgumentNullException">`items` is a null reference (Nothing in Visual Basic).</exception>
  public void PushRange(T[] items);

  /// <summary>Inserts multiple objects at the top of the `System.Collections.Concurrent.ConcurrentStack` atomically.</summary>
  /// <param name="items">The objects to push onto the `System.Collections.Concurrent.ConcurrentStack`.</param>
  /// <param name="startIndex">The zero-based offset in `items` at which to begin inserting elements onto the top of the `System.Collections.Concurrent.ConcurrentStack`.</param>
  /// <param name="count">The number of elements to be inserted onto the top of the `System.Collections.Concurrent.ConcurrentStack`.</param>
  /// <exception cref="T:System.ArgumentNullException">`items` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `count` is negative. Or `startIndex` is greater than or equal to the length of `items`.</exception>
  /// <exception cref="T:System.ArgumentException">`startIndex` + `count` is greater than the length of `items`.</exception>
  public void PushRange(T[] items, int startIndex, int count);

  /// <summary>Copies the items stored in the `System.Collections.Concurrent.ConcurrentStack` to a new array.</summary>
  /// <returns>A new array containing a snapshot of elements copied from the `System.Collections.Concurrent.ConcurrentStack`.</returns>
  public T[] ToArray();

  /// <summary>Attempts to return an object from the top of the `System.Collections.Concurrent.ConcurrentStack` without removing it.</summary>
  /// <param name="result">When this method returns, `result` contains an object from the top of the `System.Collections.Concurrent.ConcurrentStack` or an unspecified value if the operation failed.</param>
  /// <returns>`true` if and object was returned successfully; otherwise, `false`.</returns>
  public bool TryPeek(out T result);

  /// <summary>Attempts to pop and return the object at the top of the `System.Collections.Concurrent.ConcurrentStack`.</summary>
  /// <param name="result">When this method returns, if the operation was successful, `result` contains the object removed. If no object was available to be removed, the value is unspecified.</param>
  /// <returns>`true` if an element was removed and returned from the top of the `System.Collections.Concurrent.ConcurrentStack` successfully; otherwise, `false`.</returns>
  public bool TryPop(out T result);

  /// <summary>Attempts to pop and return multiple objects from the top of the `System.Collections.Concurrent.ConcurrentStack` atomically.</summary>
  /// <param name="items">The `System.Array` to which objects popped from the top of the `System.Collections.Concurrent.ConcurrentStack` will be added.</param>
  /// <exception cref="T:System.ArgumentNullException">`items` is a null argument (Nothing in Visual Basic).</exception>
  /// <returns>The number of objects successfully popped from the top of the `System.Collections.Concurrent.ConcurrentStack` and inserted in `items`.</returns>
  public int TryPopRange(T[] items);

  /// <summary>Attempts to pop and return multiple objects from the top of the `System.Collections.Concurrent.ConcurrentStack` atomically.</summary>
  /// <param name="items">The `System.Array` to which objects popped from the top of the `System.Collections.Concurrent.ConcurrentStack` will be added.</param>
  /// <param name="startIndex">The zero-based offset in `items` at which to begin inserting elements from the top of the `System.Collections.Concurrent.ConcurrentStack`.</param>
  /// <param name="count">The number of elements to be popped from top of the `System.Collections.Concurrent.ConcurrentStack` and inserted into `items`.</param>
  /// <exception cref="T:System.ArgumentNullException">`items` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`startIndex` or `count` is negative. Or `startIndex` is greater than or equal to the length of `items`.</exception>
  /// <exception cref="T:System.ArgumentException">`startIndex` + `count` is greater than the length of `items`.</exception>
  /// <returns>The number of objects successfully popped from the top of the stack and inserted in `items`.</returns>
  public int TryPopRange(T[] items, int startIndex, int count);
}
