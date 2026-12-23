using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableQueue` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableQueue {

  /// <summary>Creates a new immutable queue that contains the specified items.</summary>
  /// <param name="items">The items to add to the queue before immutability is applied.</param>
  /// <returns>An immutable queue that contains the specified items.</returns>
  public static ImmutableQueue<T> CreateRange<T>(IEnumerable<T> items);

  /// <summary>Creates an empty immutable queue.</summary>
  /// <returns>An empty immutable queue.</returns>
  public static ImmutableQueue<T> Create<T>();

  /// <summary>Creates a new immutable queue that contains the specified item.</summary>
  /// <param name="item">The item to prepopulate the queue with.</param>
  /// <returns>A new immutable queue that contains the specified item.</returns>
  public static ImmutableQueue<T> Create<T>(T item);

  /// <summary>Creates a new immutable queue that contains the specified array of items.</summary>
  /// <param name="items">An array that contains the items to prepopulate the queue with.</param>
  /// <returns>A new immutable queue that contains the specified items.</returns>
  public static ImmutableQueue<T> Create<T>(params T[] items);

  /// <summary>Creates a new immutable queue that contains the specified array of items.</summary>
  /// <param name="items">A span that contains the items to prepopulate the queue with.</param>
  /// <returns>A new immutable queue that contains the specified items.</returns>
  public static ImmutableQueue<T> Create<T>(ReadOnlySpan<T> items);

  /// <summary>Removes the item at the beginning of the immutable queue, and returns the new queue.</summary>
  /// <param name="queue">The queue to remove the item from.</param>
  /// <param name="value">When this method returns, contains the item from the beginning of the queue.</param>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>The new queue with the item removed.</returns>
  public static IImmutableQueue<T> Dequeue<T>(IImmutableQueue<T> queue, out T value);
}
