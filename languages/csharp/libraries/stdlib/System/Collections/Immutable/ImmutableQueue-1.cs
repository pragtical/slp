using System.Collections.Immutable;

/// <summary>Represents an immutable queue. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableQueue<T> {

  /// <summary>Gets an empty immutable queue.</summary>
  /// <returns>An empty immutable queue.</returns>
  public static ImmutableQueue<T> Empty { get; }

  /// <summary>Gets a value that indicates whether this immutable queue is empty. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  /// <returns>`true` if this queue is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Removes all objects from the immutable queue.</summary>
  /// <returns>The empty immutable queue.</returns>
  public ImmutableQueue<T> Clear();

  /// <summary>Removes the element at the beginning of the immutable queue, and returns the new queue.</summary>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The new immutable queue; never `null`.</returns>
  public ImmutableQueue<T> Dequeue();

  /// <summary>Removes the item at the beginning of the immutable queue, and returns the new queue.</summary>
  /// <param name="value">When this method returns, contains the element from the beginning of the queue.</param>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The new immutable queue with the beginning element removed.</returns>
  public ImmutableQueue<T> Dequeue(out T value);

  /// <summary>Adds an element to the end of the immutable queue, and returns the new queue.</summary>
  /// <param name="value">The element to add.</param>
  /// <returns>The new immutable queue.</returns>
  public ImmutableQueue<T> Enqueue(T value);

  /// <summary>Returns an enumerator that iterates through the immutable queue.</summary>
  /// <returns>An enumerator that can be used to iterate through the queue.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns the element at the beginning of the immutable queue without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The element at the beginning of the queue.</returns>
  public T Peek();

  /// <summary>Gets a read-only reference to the element at the front of the queue.</summary>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>Read-only reference to the element at the front of the queue.</returns>
  public T PeekRef();

  /// <summary>Enumerates the contents of an immutable queue without allocating any memory. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Advances the enumerator to the next element of the immutable queue.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the queue.</returns>
    public bool MoveNext();
  }
}
