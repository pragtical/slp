using System.Collections;

/// <summary>Represents a first-in, first-out collection of objects.</summary>
public class Queue {

  /// <summary>Gets the number of elements contained in the `System.Collections.Queue`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Queue`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.Queue` is synchronized (thread safe).</summary>
  /// <returns>`true` if access to the `System.Collections.Queue` is synchronized (thread safe); otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Queue`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.Queue`.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Queue` class that is empty, has the default initial capacity, and uses the default growth factor.</summary>
  public Queue();

  /// <summary>Initializes a new instance of the `System.Collections.Queue` class that contains elements copied from the specified collection, has the same initial capacity as the number of elements copied, and uses the default growth factor.</summary>
  /// <param name="col">The `System.Collections.ICollection` to copy elements from.</param>
  /// <exception cref="T:System.ArgumentNullException">`col` is `null`.</exception>
  public Queue(ICollection col);

  /// <summary>Initializes a new instance of the `System.Collections.Queue` class that is empty, has the specified initial capacity, and uses the default growth factor.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Queue` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public Queue(int capacity);

  /// <summary>Initializes a new instance of the `System.Collections.Queue` class that is empty, has the specified initial capacity, and uses the specified growth factor.</summary>
  /// <param name="capacity">The initial number of elements that the `System.Collections.Queue` can contain.</param>
  /// <param name="growFactor">The factor by which the capacity of the `System.Collections.Queue` is expanded.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `growFactor` is less than 1.0 or greater than 10.0.</exception>
  public Queue(int capacity, float growFactor);

  /// <summary>Removes all objects from the `System.Collections.Queue`.</summary>
  public void Clear();

  /// <summary>Creates a shallow copy of the `System.Collections.Queue`.</summary>
  /// <returns>A shallow copy of the `System.Collections.Queue`.</returns>
  public object Clone();

  /// <summary>Determines whether an element is in the `System.Collections.Queue`.</summary>
  /// <param name="obj">The `System.Object` to locate in the `System.Collections.Queue`. The value can be `null`.</param>
  /// <returns>`true` if `obj` is found in the `System.Collections.Queue`; otherwise, `false`.</returns>
  public bool Contains(object obj);

  /// <summary>Copies the `System.Collections.Queue` elements to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Queue`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.Queue` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.ArrayTypeMismatchException">The type of the source `System.Collections.Queue` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Removes and returns the object at the beginning of the `System.Collections.Queue`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Queue` is empty.</exception>
  /// <returns>The object that is removed from the beginning of the `System.Collections.Queue`.</returns>
  public object Dequeue();

  /// <summary>Adds an object to the end of the `System.Collections.Queue`.</summary>
  /// <param name="obj">The object to add to the `System.Collections.Queue`. The value can be `null`.</param>
  public void Enqueue(object obj);

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Queue`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Collections.Queue`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Returns the object at the beginning of the `System.Collections.Queue` without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Queue` is empty.</exception>
  /// <returns>The object at the beginning of the `System.Collections.Queue`.</returns>
  public object Peek();

  /// <summary>Returns a new `System.Collections.Queue` that wraps the original queue, and is thread safe.</summary>
  /// <param name="queue">The `System.Collections.Queue` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`queue` is `null`.</exception>
  /// <returns>A `System.Collections.Queue` wrapper that is synchronized (thread safe).</returns>
  public static Queue Synchronized(Queue queue);

  /// <summary>Copies the `System.Collections.Queue` elements to a new array.</summary>
  /// <returns>A new array containing elements copied from the `System.Collections.Queue`.</returns>
  public object[] ToArray();

  /// <summary>Sets the capacity to the actual number of elements in the `System.Collections.Queue`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Queue` is read-only.</exception>
  public void TrimToSize();
}
