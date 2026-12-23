using System.Collections.Generic;

/// <summary>Represents a node in a `System.Collections.Generic.LinkedList`. This class cannot be inherited.</summary>
public class LinkedListNode<T> {

  /// <summary>Gets the `System.Collections.Generic.LinkedList` that the `System.Collections.Generic.LinkedListNode` belongs to.</summary>
  /// <returns>A reference to the `System.Collections.Generic.LinkedList` that the `System.Collections.Generic.LinkedListNode` belongs to, or `null` if the `System.Collections.Generic.LinkedListNode` is not linked.</returns>
  public LinkedList<T> List { get; }

  /// <summary>Gets the next node in the `System.Collections.Generic.LinkedList`.</summary>
  /// <returns>A reference to the next node in the `System.Collections.Generic.LinkedList`, or `null` if the current node is the last element (`System.Collections.Generic.LinkedList.Last`) of the `System.Collections.Generic.LinkedList`.</returns>
  public LinkedListNode<T> Next { get; }

  /// <summary>Gets the previous node in the `System.Collections.Generic.LinkedList`.</summary>
  /// <returns>A reference to the previous node in the `System.Collections.Generic.LinkedList`, or `null` if the current node is the first element (`System.Collections.Generic.LinkedList.First`) of the `System.Collections.Generic.LinkedList`.</returns>
  public LinkedListNode<T> Previous { get; }

  /// <summary>Gets the value contained in the node.</summary>
  /// <returns>The value contained in the node.</returns>
  public T Value { get; set; }

  /// <summary>Gets a reference to the value held by the node.</summary>
  /// <returns>A reference to the value held by the node.</returns>
  public T ValueRef { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Generic.LinkedListNode` class, containing the specified value.</summary>
  /// <param name="value">The value to contain in the `System.Collections.Generic.LinkedListNode`.</param>
  public LinkedListNode(T value);
}
