using System.Collections.Generic;

/// <summary>Represents a doubly linked list.</summary>
public class LinkedList<T> {

  /// <summary>Gets the number of nodes actually contained in the `System.Collections.Generic.LinkedList`.</summary>
  /// <returns>The number of nodes actually contained in the `System.Collections.Generic.LinkedList`.</returns>
  public int Count { get; }

  /// <summary>Gets the first node of the `System.Collections.Generic.LinkedList`.</summary>
  /// <returns>The first `System.Collections.Generic.LinkedListNode` of the `System.Collections.Generic.LinkedList`.</returns>
  public LinkedListNode<T> First { get; }

  /// <summary>Gets the last node of the `System.Collections.Generic.LinkedList`.</summary>
  /// <returns>The last `System.Collections.Generic.LinkedListNode` of the `System.Collections.Generic.LinkedList`.</returns>
  public LinkedListNode<T> Last { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.LinkedList` class that is empty.</summary>
  public LinkedList();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.LinkedList` class that contains elements copied from the specified `System.Collections.IEnumerable` and has sufficient capacity to accommodate the number of elements copied.</summary>
  /// <param name="collection">The `System.Collections.IEnumerable` whose elements are copied to the new `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`collection` is `null`.</exception>
  public LinkedList(IEnumerable<T> collection);

  /// <summary>Adds the specified new node after the specified existing node in the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The `System.Collections.Generic.LinkedListNode` after which to insert `newNode`.</param>
  /// <param name="newNode">The new `System.Collections.Generic.LinkedListNode` to add to the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`. -or- `newNode` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` is not in the current `System.Collections.Generic.LinkedList`. -or- `newNode` belongs to another `System.Collections.Generic.LinkedList`.</exception>
  public void AddAfter(LinkedListNode<T> node, LinkedListNode<T> newNode);

  /// <summary>Adds a new node containing the specified value after the specified existing node in the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The `System.Collections.Generic.LinkedListNode` after which to insert a new `System.Collections.Generic.LinkedListNode` containing `value`.</param>
  /// <param name="value">The value to add to the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` is not in the current `System.Collections.Generic.LinkedList`.</exception>
  /// <returns>The new `System.Collections.Generic.LinkedListNode` containing `value`.</returns>
  public LinkedListNode<T> AddAfter(LinkedListNode<T> node, T value);

  /// <summary>Adds the specified new node before the specified existing node in the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The `System.Collections.Generic.LinkedListNode` before which to insert `newNode`.</param>
  /// <param name="newNode">The new `System.Collections.Generic.LinkedListNode` to add to the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`. -or- `newNode` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` is not in the current `System.Collections.Generic.LinkedList`. -or- `newNode` belongs to another `System.Collections.Generic.LinkedList`.</exception>
  public void AddBefore(LinkedListNode<T> node, LinkedListNode<T> newNode);

  /// <summary>Adds a new node containing the specified value before the specified existing node in the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The `System.Collections.Generic.LinkedListNode` before which to insert a new `System.Collections.Generic.LinkedListNode` containing `value`.</param>
  /// <param name="value">The value to add to the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` is not in the current `System.Collections.Generic.LinkedList`.</exception>
  /// <returns>The new `System.Collections.Generic.LinkedListNode` containing `value`.</returns>
  public LinkedListNode<T> AddBefore(LinkedListNode<T> node, T value);

  /// <summary>Adds the specified new node at the start of the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The new `System.Collections.Generic.LinkedListNode` to add at the start of the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` belongs to another `System.Collections.Generic.LinkedList`.</exception>
  public void AddFirst(LinkedListNode<T> node);

  /// <summary>Adds a new node containing the specified value at the start of the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="value">The value to add at the start of the `System.Collections.Generic.LinkedList`.</param>
  /// <returns>The new `System.Collections.Generic.LinkedListNode` containing `value`.</returns>
  public LinkedListNode<T> AddFirst(T value);

  /// <summary>Adds the specified new node at the end of the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The new `System.Collections.Generic.LinkedListNode` to add at the end of the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` belongs to another `System.Collections.Generic.LinkedList`.</exception>
  public void AddLast(LinkedListNode<T> node);

  /// <summary>Adds a new node containing the specified value at the end of the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="value">The value to add at the end of the `System.Collections.Generic.LinkedList`.</param>
  /// <returns>The new `System.Collections.Generic.LinkedListNode` containing `value`.</returns>
  public LinkedListNode<T> AddLast(T value);

  /// <summary>Removes all nodes from the `System.Collections.Generic.LinkedList`.</summary>
  public void Clear();

  /// <summary>Determines whether a value is in the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.LinkedList`. The value can be `null` for reference types.</param>
  /// <returns>`true` if `value` is found in the `System.Collections.Generic.LinkedList`; otherwise, `false`.</returns>
  public bool Contains(T value);

  /// <summary>Copies the entire `System.Collections.Generic.LinkedList` to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Generic.LinkedList`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in the source `System.Collections.Generic.LinkedList` is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Finds the first node that contains the specified value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.LinkedList`.</param>
  /// <returns>The first `System.Collections.Generic.LinkedListNode` that contains the specified value, if found; otherwise, `null`.</returns>
  public LinkedListNode<T> Find(T value);

  /// <summary>Finds the last node that contains the specified value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Generic.LinkedList`.</param>
  /// <returns>The last `System.Collections.Generic.LinkedListNode` that contains the specified value, if found; otherwise, `null`.</returns>
  public LinkedListNode<T> FindLast(T value);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.LinkedList`.</summary>
  /// <returns>An `System.Collections.Generic.LinkedList.Enumerator` for the `System.Collections.Generic.LinkedList`.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize the `System.Collections.Generic.LinkedList` instance.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object that contains the information required to serialize the `System.Collections.Generic.LinkedList` instance.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object that contains the source and destination of the serialized stream associated with the `System.Collections.Generic.LinkedList` instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and raises the deserialization event when the deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.Runtime.Serialization.SerializationInfo` object associated with the current `System.Collections.Generic.LinkedList` instance is invalid.</exception>
  public void OnDeserialization(object sender);

  /// <summary>Removes the specified node from the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="node">The `System.Collections.Generic.LinkedListNode` to remove from the `System.Collections.Generic.LinkedList`.</param>
  /// <exception cref="T:System.ArgumentNullException">`node` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`node` is not in the current `System.Collections.Generic.LinkedList`.</exception>
  public void Remove(LinkedListNode<T> node);

  /// <summary>Removes the first occurrence of the specified value from the `System.Collections.Generic.LinkedList`.</summary>
  /// <param name="value">The value to remove from the `System.Collections.Generic.LinkedList`.</param>
  /// <returns>`true` if the element containing `value` is successfully removed; otherwise, `false`. This method also returns `false` if `value` was not found in the original `System.Collections.Generic.LinkedList`.</returns>
  public bool Remove(T value);

  /// <summary>Removes the node at the start of the `System.Collections.Generic.LinkedList`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.LinkedList` is empty.</exception>
  public void RemoveFirst();

  /// <summary>Removes the node at the end of the `System.Collections.Generic.LinkedList`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.LinkedList` is empty.</exception>
  public void RemoveLast();

  /// <summary>Enumerates the elements of a `System.Collections.Generic.LinkedList`.</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element in the `System.Collections.Generic.LinkedList` at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Releases all resources used by the `System.Collections.Generic.LinkedList.Enumerator`.</summary>
    public void Dispose();

    /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.LinkedList`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
