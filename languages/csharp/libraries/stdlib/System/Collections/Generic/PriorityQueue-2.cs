using System.Collections.Generic;

/// <summary>Represents a collection of items that have a value and a priority. On dequeue, the item with the lowest priority value is removed.</summary>
public class PriorityQueue<TElement,TPriority> {

  /// <summary>Gets the priority comparer used by the `System.Collections.Generic.PriorityQueue`.</summary>
  /// <returns>The comparer that determines the priority of items in the queue.</returns>
  public IComparer<TPriority> Comparer { get; }

  /// <summary>Gets the number of elements contained in the `System.Collections.Generic.PriorityQueue`.</summary>
  /// <returns>The number of elements contained in the queue.</returns>
  public int Count { get; }

  /// <summary>Gets the total numbers of elements the queue's backing storage can hold without resizing.</summary>
  public int Capacity { get; }

  /// <summary>Gets a collection that enumerates the elements of the queue in an unordered manner.</summary>
  public UnorderedItemsCollection<TElement,TPriority> UnorderedItems { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.PriorityQueue` class.</summary>
  public PriorityQueue();

  /// <summary>Initializes a new instance of the `System.Collections.Generic.PriorityQueue` class with the specified custom priority comparer.</summary>
  /// <param name="comparer">Custom comparer dictating the ordering of elements. Uses `System.Collections.Generic.Comparer.Default` if the argument is `null`.</param>
  public PriorityQueue(IComparer<TPriority> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.PriorityQueue` class that is populated with the specified elements and priorities.</summary>
  /// <param name="items">The pairs of elements and priorities with which to populate the queue.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified `items` argument was `null`.</exception>
  public PriorityQueue(IEnumerable<ValueTuple<TElement,TPriority>> items);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.PriorityQueue` class that is populated with the specified elements and priorities, and with the specified custom priority comparer.</summary>
  /// <param name="items">The pairs of elements and priorities with which to populate the queue.</param>
  /// <param name="comparer">Custom comparer dictating the ordering of elements. Uses `System.Collections.Generic.Comparer.Default` if the argument is `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified `items` argument was `null`.</exception>
  public PriorityQueue(IEnumerable<ValueTuple<TElement,TPriority>> items, IComparer<TPriority> comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.PriorityQueue` class with the specified initial capacity.</summary>
  /// <param name="initialCapacity">Initial capacity to allocate in the underlying heap array.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `initialCapacity` was negative.</exception>
  public PriorityQueue(int initialCapacity);

  /// <summary>Initializes a new instance of the `System.Collections.Generic.PriorityQueue` class with the specified initial capacity and custom priority comparer.</summary>
  /// <param name="initialCapacity">Initial capacity to allocate in the underlying heap array.</param>
  /// <param name="comparer">Custom comparer dictating the ordering of elements. Uses `System.Collections.Generic.Comparer.Default` if the argument is `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `initialCapacity` was negative.</exception>
  public PriorityQueue(int initialCapacity, IComparer<TPriority> comparer);

  /// <summary>Removes all items from the `System.Collections.Generic.PriorityQueue`.</summary>
  public void Clear();

  /// <summary>Removes and returns the minimal element from the `System.Collections.Generic.PriorityQueue` - that is, the element with the lowest priority value.</summary>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The minimal element of the `System.Collections.Generic.PriorityQueue`.</returns>
  public TElement Dequeue();

  /// <summary>Removes the minimal element and then immediately adds the specified element with associated priority to the `System.Collections.Generic.PriorityQueue`.</summary>
  /// <param name="element">The element to add to the `System.Collections.Generic.PriorityQueue`.</param>
  /// <param name="priority">The priority with which to associate the new element.</param>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The minimal element removed before performing the enqueue operation.</returns>
  public TElement DequeueEnqueue(TElement element, TPriority priority);

  /// <summary>Adds the specified element with associated priority to the `System.Collections.Generic.PriorityQueue`.</summary>
  /// <param name="element">The element to add to the `System.Collections.Generic.PriorityQueue`.</param>
  /// <param name="priority">The priority with which to associate the new element.</param>
  public void Enqueue(TElement element, TPriority priority);

  /// <summary>Adds the specified element with associated priority to the `System.Collections.Generic.PriorityQueue`, and immediately removes the minimal element, returning the result.</summary>
  /// <param name="element">The element to add to the `System.Collections.Generic.PriorityQueue`.</param>
  /// <param name="priority">The priority with which to associate the new element.</param>
  /// <returns>The minimal element removed after the enqueue operation.</returns>
  public TElement EnqueueDequeue(TElement element, TPriority priority);

  /// <summary>Enqueues a sequence of element-priority pairs to the `System.Collections.Generic.PriorityQueue`.</summary>
  /// <param name="items">The pairs of elements and priorities to add to the queue.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified `items` argument was `null`.</exception>
  public void EnqueueRange(IEnumerable<ValueTuple<TElement,TPriority>> items);

  /// <summary>Enqueues a sequence of elements pairs to the `System.Collections.Generic.PriorityQueue`, all associated with the specified priority.</summary>
  /// <param name="elements">The elements to add to the queue.</param>
  /// <param name="priority">The priority to associate with the new elements.</param>
  /// <exception cref="T:System.ArgumentNullException">The specified `elements` argument was `null`.</exception>
  public void EnqueueRange(IEnumerable<TElement> elements, TPriority priority);

  /// <summary>Ensures that the `System.Collections.Generic.PriorityQueue` can hold up to `capacity` items without further expansion of its backing storage.</summary>
  /// <param name="capacity">The minimum capacity to be used.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `capacity` is negative.</exception>
  /// <returns>The current capacity of the `System.Collections.Generic.PriorityQueue`.</returns>
  public int EnsureCapacity(int capacity);

  /// <summary>Returns the minimal element from the `System.Collections.Generic.PriorityQueue` without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Generic.PriorityQueue` is empty.</exception>
  /// <returns>The minimal element of the `System.Collections.Generic.PriorityQueue`.</returns>
  public TElement Peek();

  /// <summary>Removes the first occurrence that equals the specified parameter.</summary>
  /// <param name="element">The element to try to remove.</param>
  /// <param name="removedElement">The actual element that got removed from the queue.</param>
  /// <param name="priority">The priority value associated with the removed element.</param>
  /// <param name="equalityComparer">The equality comparer governing element equality.</param>
  /// <returns>`true` if matching entry was found and removed, `false` otherwise.</returns>
  public bool Remove(TElement element, out TElement removedElement, out TPriority priority, IEqualityComparer<TElement> equalityComparer = default);

  /// <summary>Sets the capacity to the actual number of items in the `System.Collections.Generic.PriorityQueue`, if that is less than 90 percent of current capacity.</summary>
  public void TrimExcess();

  /// <summary>Removes the minimal element from the `System.Collections.Generic.PriorityQueue`, and copies it and its associated priority to the `element` and `priority` arguments.</summary>
  /// <param name="element">When this method returns, contains the removed element.</param>
  /// <param name="priority">When this method returns, contains the priority associated with the removed element.</param>
  /// <returns>`true` if the element is successfully removed; `false` if the `System.Collections.Generic.PriorityQueue` is empty.</returns>
  public bool TryDequeue(out TElement element, out TPriority priority);

  /// <summary>Returns a value that indicates whether there is a minimal element in the `System.Collections.Generic.PriorityQueue`, and if one is present, copies it and its associated priority to the `element` and `priority` arguments. The element is not removed from the `System.Collections.Generic.PriorityQueue`.</summary>
  /// <param name="element">When this method returns, contains the minimal element in the queue.</param>
  /// <param name="priority">When this method returns, contains the priority associated with the minimal element.</param>
  /// <returns>`true` if there is a minimal element; `false` if the `System.Collections.Generic.PriorityQueue` is empty.</returns>
  public bool TryPeek(out TElement element, out TPriority priority);

  /// <summary>Enumerates the contents of a `System.Collections.Generic.PriorityQueue`, without any ordering guarantees.</summary>
  public class UnorderedItemsCollection<TElement,TPriority> {

    /// <summary>Gets the number of elements in the collection.</summary>
    /// <returns>The number of elements in the collection.</returns>
    public int Count { get; }

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Generic.PriorityQueue.UnorderedItems`.</summary>
    /// <returns>An `System.Collections.Generic.PriorityQueue.UnorderedItemsCollection.Enumerator` for the `System.Collections.Generic.PriorityQueue.UnorderedItems`.</returns>
    public Enumerator<TElement,TPriority> GetEnumerator();

    /// <summary>Enumerates the element and priority pairs of a `System.Collections.Generic.PriorityQueue`, without any ordering guarantees.</summary>
    public struct Enumerator<TElement,TPriority> {

      /// <summary>Gets the element at the current position of the enumerator.</summary>
      /// <returns>The element in the collection at the current position of the enumerator.</returns>
      public ValueTuple<TElement,TPriority> Current { get; }

      /// <summary>Releases all resources used by the `System.Collections.Generic.PriorityQueue.UnorderedItemsCollection.Enumerator`.</summary>
      public void Dispose();

      /// <summary>Advances the enumerator to the next element of the `System.Collections.Generic.PriorityQueue.UnorderedItems`.</summary>
      /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
      public bool MoveNext();
    }
  }
}
