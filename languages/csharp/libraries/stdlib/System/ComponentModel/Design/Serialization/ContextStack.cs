using System.ComponentModel.Design.Serialization;

/// <summary>Provides a stack object that can be used by a serializer to make information available to nested serializers.</summary>
public class ContextStack {

  /// <summary>Gets the current object on the stack.</summary>
  /// <returns>The current object on the stack, or `null` if no objects were pushed.</returns>
  public object Current { get; }

  /// <summary>Gets the object on the stack at the specified level.</summary>
  /// <param name="level">The level of the object to retrieve on the stack. Level 0 is the top of the stack, level 1 is the next down, and so on. This level must be 0 or greater. If level is greater than the number of levels on the stack, it returns `null`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`level` is less than 0.</exception>
  /// <returns>The object on the stack at the specified level, or `null` if no object exists at that level.</returns>
  public object Item { get; }

  /// <summary>Gets the first object on the stack that inherits from or implements the specified type.</summary>
  /// <param name="type">A type to retrieve from the context stack.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>The first object on the stack that inherits from or implements the specified type, or `null` if no object on the stack implements the type.</returns>
  public object Item { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.Serialization.ContextStack` class.</summary>
  public ContextStack();

  /// <summary>Appends an object to the end of the stack, rather than pushing it onto the top of the stack.</summary>
  /// <param name="context">A context object to append to the stack.</param>
  /// <exception cref="T:System.ArgumentNullException">`context` is `null`.</exception>
  public void Append(object context);

  /// <summary>Removes the current object off of the stack, returning its value.</summary>
  /// <returns>The object removed from the stack; `null` if no objects are on the stack.</returns>
  public object Pop();

  /// <summary>Pushes, or places, the specified object onto the stack.</summary>
  /// <param name="context">The context object to push onto the stack.</param>
  /// <exception cref="T:System.ArgumentNullException">`context` is `null`.</exception>
  public void Push(object context);
}
