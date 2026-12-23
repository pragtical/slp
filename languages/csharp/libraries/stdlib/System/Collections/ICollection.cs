using System.Collections;

/// <summary>Defines size, enumerators, and synchronization methods for all nongeneric collections.</summary>
public interface ICollection {

  /// <summary>Gets the number of elements contained in the `System.Collections.ICollection`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.ICollection` is synchronized (thread safe).</summary>
  /// <returns>`true` if access to the `System.Collections.ICollection` is synchronized (thread safe); otherwise, `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.ICollection`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.ICollection`.</returns>
  public object SyncRoot { get; }

  /// <summary>Copies the elements of the `System.Collections.ICollection` to an `System.Array`, starting at a particular `System.Array` index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from `System.Collections.ICollection`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.ICollection` is greater than the available space from `index` to the end of the destination `array`. -or- The type of the source `System.Collections.ICollection` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);
}
