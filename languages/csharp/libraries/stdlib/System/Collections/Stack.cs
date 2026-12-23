using System.Collections;

/// <summary>Represents a simple last-in-first-out (LIFO) non-generic collection of objects.</summary>
public class Stack {

  /// <summary>Gets the number of elements contained in the `System.Collections.Stack`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Stack`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.Stack` is synchronized (thread safe).</summary>
  /// <returns>`true`, if access to the `System.Collections.Stack` is synchronized (thread safe); otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Stack`.</summary>
  /// <returns>An `System.Object` that can be used to synchronize access to the `System.Collections.Stack`.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Stack` class that is empty and has the default initial capacity.</summary>
  public Stack();

  /// <summary>Initializes a new instance of the `System.Collections.Stack` class that contains elements copied from the specified collection and has the same initial capacity as the number of elements copied.</summary>
  /// <param name="col">The `System.Collections.ICollection` to copy elements from.</param>
  /// <exception cref="T:System.ArgumentNullException">`col` is `null`.</exception>
  public Stack(ICollection col);

  /// <summary>Initializes a new instance of the `System.Collections.Stack` class that is empty and has the specified initial capacity or the default initial capacity, whichever is greater.</summary>
  /// <param name="initialCapacity">The initial number of elements that the `System.Collections.Stack` can contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`initialCapacity` is less than zero.</exception>
  public Stack(int initialCapacity);

  /// <summary>Removes all objects from the `System.Collections.Stack`.</summary>
  public void Clear();

  /// <summary>Creates a shallow copy of the `System.Collections.Stack`.</summary>
  /// <returns>A shallow copy of the `System.Collections.Stack`.</returns>
  public object Clone();

  /// <summary>Determines whether an element is in the `System.Collections.Stack`.</summary>
  /// <param name="obj">The object to locate in the `System.Collections.Stack`. The value can be `null`.</param>
  /// <returns>`true`, if `obj` is found in the `System.Collections.Stack`; otherwise, `false`.</returns>
  public bool Contains(object obj);

  /// <summary>Copies the `System.Collections.Stack` to an existing one-dimensional `System.Array`, starting at the specified array index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.Stack`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.Stack` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.Stack` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Returns an `System.Collections.IEnumerator` for the `System.Collections.Stack`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Collections.Stack`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Returns the object at the top of the `System.Collections.Stack` without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Stack` is empty.</exception>
  /// <returns>The `System.Object` at the top of the `System.Collections.Stack`.</returns>
  public object Peek();

  /// <summary>Removes and returns the object at the top of the `System.Collections.Stack`.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Stack` is empty.</exception>
  /// <returns>The `System.Object` removed from the top of the `System.Collections.Stack`.</returns>
  public object Pop();

  /// <summary>Inserts an object at the top of the `System.Collections.Stack`.</summary>
  /// <param name="obj">The `System.Object` to push onto the `System.Collections.Stack`. The value can be `null`.</param>
  public void Push(object obj);

  /// <summary>Returns a synchronized (thread safe) wrapper for the `System.Collections.Stack`.</summary>
  /// <param name="stack">The `System.Collections.Stack` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`stack` is `null`.</exception>
  /// <returns>A synchronized wrapper around the `System.Collections.Stack`.</returns>
  public static Stack Synchronized(Stack stack);

  /// <summary>Copies the `System.Collections.Stack` to a new array.</summary>
  /// <returns>A new array containing copies of the elements of the `System.Collections.Stack`.</returns>
  public object[] ToArray();
}
