using System.Collections.Generic;

/// <summary>Represents a variable size last-in-first-out (LIFO) collection of instances of the same specified type.</summary>
public class Stack<T> {

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.Stack`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.Stack`.</returns>
  public int Count { get; }

  /// <summary>Gets the total numbers of elements the internal data structure can hold without resizing.</summary>
  public int Capacity { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Stack` class that is empty and has the default initial capacity.</summary>
  public Stack();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Stack` class that contains elements copied from the specified collection and has sufficient capacity to accommodate the number of elements copied.</summary>
  /// <param name="collection">The collection to copy elements from.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public Stack(IEnumerable<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.Stack` class that is empty and has the specified initial capacity or the default initial capacity, whichever is greater.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Generic.Stack` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public Stack(int capacity);

  /// <summary>Removes all objects from the `System.Collections.Generic.Stack`.</summary>
  public void Clear();

  /// <summary>Determines whether an element is in the `System.Collections.Generic.Stack`.</summary>
  /// <param name="item">The object to locate in the `System.Collections.Generic.Stack`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `item` is found in the `System.Collections.Generic.Stack`; otherwise, `false`.</returns>
  public bool Contains(T item);

  /// <summary>Copies the `System.Collections.Generic.Stack` to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.Stack`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.Stack` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int arrayIndex);

  /// <summary>Returns an enumerator for the `System.Collections.Generic.Stack`.</summary>
  /// <returns>An `System.Collections.Generic.Stack.Enumerator` for the `System.Collections.Generic.Stack`.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns the object at the top of the `System.Collections.Generic.Stack` without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.Stack` is empty.</exception>
  /// <returns>The object at the top of the `System.Collections.Generic.Stack`.</returns>
  public T Peek();

  /// <summary>Removes and returns the object at the top of the `System.Collections.Generic.Stack`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.Stack` is empty.</exception>
  /// <returns>The object removed from the top of the `System.Collections.Generic.Stack`.</returns>
  public T Pop();

  /// <summary>Inserts an object at the top of the `System.Collections.Generic.Stack`.</summary>
  /// <param name="item">The object to push onto the `System.Collections.Generic.Stack`. The value can be `null` for reference types.</param>
  public void Push(T item);

  /// <summary>Ensures that the capacity of this Stack is at least the specified `capacity`. If the current capacity is less than `capacity`, it is increased to at least the specified `capacity`.</summary>
  /// <param name="capacity">The minimum capacity to ensure.</param>
  /// <returns>The new capacity of this stack.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Copies the `System.Collections.Generic.Stack` to a new array.</summary>
  /// <returns>A new array containing copies of the elements of the `System.Collections.Generic.Stack`.</returns>
  public T[] ToArray();

  /// <summary>Sets the capacity to the actual number of elements in the `System.Collections.Generic.Stack`, if that number is less than 90 percent of current capacity.</summary>
  public void TrimExcess();

  /// <summary>Sets the capacity of a `System.Collections.Generic.Stack` object to a specified number of entries.</summary>
  /// <param name="capacity">The new capacity.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Passed capacity is lower than 0 or entries count.</exception>
  public void TrimExcess(int capacity);

  /// <summary>Returns a value that indicates whether there is an object at the top of the `System.Collections.Generic.Stack`, and if one is present, copies it to the `result` parameter. The object is not removed from the `System.Collections.Generic.Stack`.</summary>
  /// <param name="result">If present, the object at the top of the `System.Collections.Generic.Stack`; otherwise, the default value of `T`.</param>
  /// <returns>`true` if there is an object at the top of the `System.Collections.Generic.Stack`; `false` if the `System.Collections.Generic.Stack` is empty.</returns>
  public bool TryPeek(out T result);

  /// <summary>Returns a value that indicates whether there is an object at the top of the `System.Collections.Generic.Stack`, and if one is present, copies it to the `result` parameter, and removes it from the `System.Collections.Generic.Stack`.</summary>
  /// <param name="result">If present, the object at the top of the `System.Collections.Generic.Stack`; otherwise, the default value of `T`.</param>
  /// <returns>`true` if there is an object at the top of the `System.Collections.Generic.Stack`; `false` if the `System.Collections.Generic.Stack` is empty.</returns>
  public bool TryPop(out T result);

  /// <summary>Enumerates the elements of a `System.Collections.Generic.Stack`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first element of the collection or after the last element.</exception>
    /// <returns>The element in the `System.Collections.Generic.Stack` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.Stack.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.Stack`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
