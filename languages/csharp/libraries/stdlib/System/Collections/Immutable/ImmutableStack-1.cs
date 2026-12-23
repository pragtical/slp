using System.Collections.Immutable;

/// <summary>Represents an immutable stack. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableStack<T> {

  /// <summary>Gets an empty immutable stack.</summary>
  /// <returns>An empty immutable stack.</returns>
  public static ImmutableStack<T> Empty { get; }

  /// <summary>Gets a value that indicates whether this instance of the immutable stack is empty.</summary>
  /// <returns>`true` if this instance is empty; otherwise, `false`.</returns>
  public bool IsEmpty { get; }

  /// <summary>Removes all objects from the immutable stack.</summary>
  /// <returns>An empty immutable stack.</returns>
  public ImmutableStack<T> Clear();

  /// <summary>Returns an enumerator that iterates through the immutable stack.</summary>
  /// <returns>An enumerator that can be used to iterate through the stack.</returns>
  public Enumerator<T> GetEnumerator();

  /// <summary>Returns the object at the top of the stack without removing it.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>The object at the top of the stack.</returns>
  public T Peek();

  /// <summary>Gets a read-only reference to the element on the top of the stack.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>A read-only reference to the element on the top of the stack.</returns>
  public T PeekRef();

  /// <summary>Removes the element at the top of the immutable stack and returns the stack after the removal.</summary>
  /// <exception cref="T:System.InvalidOperationException">The stack is empty.</exception>
  /// <returns>A stack; never `null`.</returns>
  public ImmutableStack<T> Pop();

  /// <summary>Removes the specified element from the immutable stack and returns the stack after the removal.</summary>
  /// <param name="value">The value to remove from the stack.</param>
  /// <returns>A stack; never `null`.</returns>
  public ImmutableStack<T> Pop(out T value);

  /// <summary>Inserts an object at the top of the immutable stack and returns the new stack.</summary>
  /// <param name="value">The object to push onto the stack.</param>
  /// <returns>The new stack.</returns>
  public ImmutableStack<T> Push(T value);

  /// <summary>Enumerates the contents of an immutable stack without allocating any memory. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
  public struct Enumerator<T> {

    /// <summary>Gets the element at the current position of the enumerator.</summary>
    /// <returns>The element at the current position of the enumerator.</returns>
    public T Current { get; }

    /// <summary>Advances the enumerator to the next element of the immutable stack.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the stack.</returns>
    public bool MoveNext();
  }
}
