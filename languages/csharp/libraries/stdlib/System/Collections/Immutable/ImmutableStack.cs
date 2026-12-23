using System.Collections.Immutable;

/// <summary>Provides a set of initialization methods for instances of the `System.Collections.Immutable.ImmutableStack` class. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableStack {

  /// <summary>Creates a new immutable stack that contains the specified items.</summary>
  /// <param name="items">The items to add to the stack before it's immutable.</param>
  /// <returns>An immutable stack that contains the specified items.</returns>
  public static ImmutableStack<T> CreateRange<T>(IEnumerable<T> items);

  /// <summary>Creates an empty immutable stack.</summary>
  /// <returns>An empty immutable stack.</returns>
  public static ImmutableStack<T> Create<T>();

  /// <summary>Creates a new immutable stack that contains the specified item.</summary>
  /// <param name="item">The item to prepopulate the stack with.</param>
  /// <returns>A new immutable collection that contains the specified item.</returns>
  public static ImmutableStack<T> Create<T>(T item);

  /// <summary>Creates a new immutable stack that contains the specified array of items.</summary>
  /// <param name="items">An array that contains the items to prepopulate the stack with.</param>
  /// <returns>A new immutable stack that contains the specified items.</returns>
  public static ImmutableStack<T> Create<T>(params T[] items);

  /// <summary>Creates a new immutable stack that contains the specified array of items.</summary>
  /// <param name="items">A span that contains the items to prepopulate the stack with.</param>
  /// <returns>A new immutable stack that contains the specified items.</returns>
  public static ImmutableStack<T> Create<T>(ReadOnlySpan<T> items);

  /// <summary>Removes the specified item from an immutable stack.</summary>
  /// <param name="stack">The stack to modify.</param>
  /// <param name="value">The item to remove from the stack.</param>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>A stack; never `null`.</returns>
  public static IImmutableStack<T> Pop<T>(IImmutableStack<T> stack, out T value);
}
