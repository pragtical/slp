using System.Collections.Concurrent;

/// <summary>Defines methods to manipulate thread-safe collections intended for producer/consumer usage. This interface provides a unified representation for producer/consumer collections so that higher level abstractions such as `System.Collections.Concurrent.BlockingCollection` can use the collection as the underlying storage mechanism.</summary>
public interface IProducerConsumerCollection<T> {

  /// <summary>Copies the elements of the `System.Collections.Concurrent.IProducerConsumerCollection` to an `System.Array`, starting at a specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the `System.Collections.Concurrent.IProducerConsumerCollection`. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is a null reference (Nothing in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`index` is equal to or greater than the length of the `array` -or- The number of elements in the collection is greater than the available space from `index` to the end of the destination `array`.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Copies the elements contained in the `System.Collections.Concurrent.IProducerConsumerCollection` to a new array.</summary>
  /// <returns>A new array containing the elements copied from the `System.Collections.Concurrent.IProducerConsumerCollection`.</returns>
  public T[] ToArray();

  /// <summary>Attempts to add an object to the `System.Collections.Concurrent.IProducerConsumerCollection`.</summary>
  /// <param name="item">The object to add to the `System.Collections.Concurrent.IProducerConsumerCollection`.</param>
  /// <exception cref="T:System.ArgumentException">The `item` was invalid for this collection.</exception>
  /// <returns>`true` if the object was added successfully; otherwise, `false`.</returns>
  public bool TryAdd(T item);

  /// <summary>Attempts to remove and return an object from the `System.Collections.Concurrent.IProducerConsumerCollection`.</summary>
  /// <param name="item">When this method returns, if the object was removed and returned successfully, `item` contains the removed object. If no object was available to be removed, the value is unspecified.</param>
  /// <returns>`true` if an object was removed and returned successfully; otherwise, `false`.</returns>
  public bool TryTake(out T item);
}
