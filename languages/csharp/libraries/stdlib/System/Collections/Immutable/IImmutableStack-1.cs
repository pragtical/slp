using System.Collections.Immutable;

/// <summary>Represents an immutable last-in-first-out (LIFO) collection. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public interface IImmutableStack<T> {

  /// <summary>Gets a value that indicates whether this immutable stack is empty.</summary>
  /// <returns>`true` if this stack is empty; otherwise,`false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Removes all objects from the immutable stack.</summary>
  /// <returns>An empty immutable stack.</returns>
  public IImmutableStack<T> Clear();

  /// <summary>Returns the element at the top of the immutable stack without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>The element at the top of the stack.</returns>
  public T Peek();

  /// <summary>Removes the element at the top of the immutable stack and returns the new stack.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>The new stack; never `null`.</returns>
  public IImmutableStack<T> Pop();

  /// <summary>Inserts an element at the top of the immutable stack and returns the new stack.</summary>
  /// <param name="value">The element to push onto the stack.</param>
  /// <returns>The new stack.</returns>
  public IImmutableStack<T> Push(T value);
}
