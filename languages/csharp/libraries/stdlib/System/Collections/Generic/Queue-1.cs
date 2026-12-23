using System.Collections.Generic;

/// <summary>Represents a first-in, first-out collection of objects.</summary>
public class Queue<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.Queue`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.Queue`.</returns>
  public int Count { get; }

  /// <summary>Gets the total numbers of elements the internal data structure can hold without resizing.</summary>
  public int Capacity { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Queue` class that is empty and has the default initial capacity.</summary>
  public Queue();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Queue` class that contains elements copied from the specified collection and has sufficient capacity to accommodate the number of elements copied.</summary>
  /// <param name="collection">The collection whose elements are copied to the new `System.Collections.Generic.Queue`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public Queue(IEnumerable<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Queue` class that is empty and has the specified initial capacity.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.Queue` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public Queue(int capacity);

  /// <summary>Removes all objects from the `System.Collections.Generic.Queue`.</summary>
  public void Clear();

  /// <summary>Determines whether an element is in the `System.Collections.Generic.Queue`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.Queue`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Generic.Queue`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the `System.Collections.Generic.Queue` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.Queue`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.Queue` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Removes and returns the object at the beginning of the `System.Collections.Generic.Queue`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.Queue` is empty.</exception>
  /// <returns>The object that is removed from the beginning of the `System.Collections.Generic.Queue`.</returns>
  public T Dequeue();

  /// <summary>Adds an object to the end of the `System.Collections.Generic.Queue`.</summary>
  /// <param name="item">The object to add to the `System.Collections.Generic.Queue`. The value can be `null` for reference types.</param>
  public void Enqueue(T item);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.Queue`.</summary>
  /// <returns>An `System.Collections.Generic.Queue.Enumerator` for the `System.Collections.Generic.Queue`.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns the object at the beginning of the `System.Collections.Generic.Queue` without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.Queue` is empty.</exception>
  /// <returns>The object at the beginning of the `System.Collections.Generic.Queue`.</returns>
  public T Peek();

  /// <summary>Copies the `System.Collections.Generic.Queue` elements to a new array.</summary>
  /// <returns>A new array containing elements copied from the `System.Collections.Generic.Queue`.</returns>
  public T[] ToArray();

  /// <summary>Sets the capacity to the actual number of elements in the `System.Collections.Generic.Queue`, if that number is less than 90 percent of current capacity.</summary>
  public void TrimExcess();

  /// <summary>Sets the capacity of a `System.Collections.Generic.Queue` object to the specified number of entries.</summary>
  /// <param name="capacity">The new capacity.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Passed capacity is lower than entries count.</exception>
  public void TrimExcess(int capacity);

  /// <summary>Ensures that the capacity of this queue is at least the specified `capacity`. If the current capacity is less than `capacity`, it is increased to at least the specified `capacity`.</summary>
  /// <param name="capacity">The minimum capacity to ensure.</param>
  /// <returns>The new capacity of this queue.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Removes the object at the beginning of the `System.Collections.Generic.Queue`, and copies it to the `result` parameter.</summary>
  /// <param name="result">The removed object.</param>
  /// <returns>`true` if the object is successfully removed; `false` if the `System.Collections.Generic.Queue` is empty.</returns>
  public bool TryDequeue(out T result);

  /// <summary>Returns a value that indicates whether there is an object at the beginning of the `System.Collections.Generic.Queue`, and if one is present, copies it to the `result` parameter. The object is not removed from the `System.Collections.Generic.Queue`.</summary>
  /// <param name="result">If present, the object at the beginning of the `System.Collections.Generic.Queue`; otherwise, the default value of `T`.</param>
  /// <returns>`true` if there is an object at the beginning of the `System.Collections.Generic.Queue`; `false` if the `System.Collections.Generic.Queue` is empty.</returns>
  public bool TryPeek(out T result);

  /// <summary>Enumerates the elements of a `System.Collections.Generic.Queue`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first element of the collection or after the last element.</exception>
    /// <returns>The element in the `System.Collections.Generic.Queue` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.Queue.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.Queue`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
