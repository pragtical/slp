using System.Threading;

/// <summary>Provides the functionality to restore the migration, or flow, of the execution context between threads.</summary>
public struct AsyncFlowControl {

  /// <summary>Releases all resources used by the current instance of the `System.Threading.AsyncFlowControl` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.AsyncFlowControl` structure is not used on the thread where it was created. -or- The `System.Threading.AsyncFlowControl` structure has already been used to call `System.Threading.AsyncFlowControl.Dispose` or `System.Threading.AsyncFlowControl.Undo`.</exception>
  public void Dispose();

  /// <summary>Determines whether the specified object is equal to the current `System.Threading.AsyncFlowControl` structure.</summary>
  /// <param name="obj">An object to compare with the current structure.</param>
  /// <returns>`true` if `obj` is an `System.Threading.AsyncFlowControl` structure and is equal to the current `System.Threading.AsyncFlowControl` structure; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the specified `System.Threading.AsyncFlowControl` structure is equal to the current `System.Threading.AsyncFlowControl` structure.</summary>
  /// <param name="obj">An `System.Threading.AsyncFlowControl` structure to compare with the current structure.</param>
  /// <returns>`true` if `obj` is equal to the current `System.Threading.AsyncFlowControl` structure; otherwise, `false`.</returns>
  public bool Equals(AsyncFlowControl obj);

  /// <summary>Gets a hash code for the current `System.Threading.AsyncFlowControl` structure.</summary>
  /// <returns>A hash code for the current `System.Threading.AsyncFlowControl` structure.</returns>
  public int GetHashCode();

  /// <summary>Restores the flow of the execution context between threads.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Threading.AsyncFlowControl` structure is not used on the thread where it was created. -or- The `System.Threading.AsyncFlowControl` structure has already been used to call `System.Threading.AsyncFlowControl.Dispose` or `System.Threading.AsyncFlowControl.Undo`.</exception>
  public void Undo();
}
