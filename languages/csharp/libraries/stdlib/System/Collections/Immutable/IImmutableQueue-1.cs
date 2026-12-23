using System.Collections.Immutable;

/// <summary>Represents an immutable first-in, first-out collection of objects. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public interface IImmutableQueue<T> {

  /// <summary>Gets a value that indicates whether this immutable queue is empty.</summary>
  /// <returns>`true` if this queue is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Returns a new queue with all the elements removed.</summary>
  /// <returns>An empty immutable queue.</returns>
  public IImmutableQueue<T> Clear();

  /// <summary>Removes the first element in the immutable queue, and returns the new queue.</summary>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The new immutable queue with the first element removed. This value is never `null`.</returns>
  public IImmutableQueue<T> Dequeue();

  /// <summary>Adds an element to the end of the immutable queue, and returns the new queue.</summary>
  /// <param name="value">The element to add.</param>
  /// <returns>The new immutable queue with the specified element added.</returns>
  public IImmutableQueue<T> Enqueue(T value);

  /// <summary>Returns the element at the beginning of the immutable queue without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The queue is empty.</exception>
  /// <returns>The element at the beginning of the queue.</returns>
  public T Peek();
}
