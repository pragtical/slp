using System.Collections.Concurrent;

/// <summary>Provides blocking and bounding capabilities for thread-safe collections that implement `System.Collections.Concurrent.IProducerConsumerCollection`.</summary>
public class BlockingCollection<T> {

  /// <summary>Gets the bounded capacity of this `System.Collections.Concurrent.BlockingCollection` instance.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <returns>The bounded capacity of this collection, or -1 if no bound was supplied.</returns>
  public int BoundedCapacity { get; }

  /// <summary>Gets the number of items contained in the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <returns>The number of items contained in the `System.Collections.Concurrent.BlockingCollection`.</returns>
  public int Count { get; }

  /// <summary>Gets whether this `System.Collections.Concurrent.BlockingCollection` has been marked as complete for adding.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <returns>Whether this collection has been marked as complete for adding.</returns>
  public bool IsAddingCompleted { get; }

  /// <summary>Gets whether this `System.Collections.Concurrent.BlockingCollection` has been marked as complete for adding and is empty.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <returns>Whether this collection has been marked as complete for adding and is empty.</returns>
  public bool IsCompleted { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.BlockingCollection` class without an upper-bound.</summary>
  public BlockingCollection();

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.BlockingCollection` class without an upper-bound and using the provided `System.Collections.Concurrent.IProducerConsumerCollection` as its underlying data store.</summary>
  /// <param name="collection">The collection to use as the underlying data store.</param>
  /// <exception cref="T:System.ArgumentNullException">The `collection` argument is null.</exception>
  public BlockingCollection(IProducerConsumerCollection<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.BlockingCollection` class with the specified upper-bound and using the provided `System.Collections.Concurrent.IProducerConsumerCollection` as its underlying data store.</summary>
  /// <param name="collection">The collection to use as the underlying data store.</param>
  /// <param name="boundedCapacity">The bounded size of the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">The `collection` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `boundedCapacity` is not a positive value.</exception>
  /// <exception cref="T:System.ArgumentException">The supplied `collection` contains more values than is permitted by `boundedCapacity`.</exception>
  public BlockingCollection(IProducerConsumerCollection<T> collection, int boundedCapacity);

  /// <summary>Initializes a new instance of the `System.Collections.Concurrent.BlockingCollection` class with the specified upper-bound.</summary>
  /// <param name="boundedCapacity">The bounded size of the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `boundedCapacity` is not a positive value.</exception>
  public BlockingCollection(int boundedCapacity);

  /// <summary>Adds the item to the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <param name="item">The item to be added to the collection. The value can be a null reference.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.BlockingCollection` has been marked as complete with regards to additions. -or- The underlying collection didn't accept the item.</exception>
  public void Add(T item);

  /// <summary>Adds the item to the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <param name="item">The item to be added to the collection. The value can be a null reference.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed or the `System.Threading.CancellationTokenSource` that owns `cancellationToken` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.BlockingCollection` has been marked as complete with regards to additions. -or- The underlying collection didn't accept the item.</exception>
  public void Add(T item, CancellationToken cancellationToken);

  /// <summary>Adds the specified item to any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item to be added to one of the collections.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or at least one of collections has been marked as complete for adding.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one underlying collection didn't accept the item.</exception>
  /// <returns>The index of the collection in the `collections` array to which the item was added.</returns>
  public static int AddToAny(BlockingCollection<T>[] collections, T item);

  /// <summary>Adds the specified item to any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item to be added to one of the collections.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one underlying collection didn't accept the item.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or at least one of collections has been marked as complete for adding.</exception>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed, or the `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed.</exception>
  /// <returns>The index of the collection in the `collections` array to which the item was added.</returns>
  public static int AddToAny(BlockingCollection<T>[] collections, T item, CancellationToken cancellationToken);

  /// <summary>Marks the `System.Collections.Concurrent.BlockingCollection` instances as not accepting any more additions.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  public void CompleteAdding();

  /// <summary>Copies all of the items in the `System.Collections.Concurrent.BlockingCollection` instance to a compatible one-dimensional array, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `System.Collections.Concurrent.BlockingCollection` instance. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `array` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `index` argument is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">The `index` argument is equal to or greater than the length of the `array`. The destination array is too small to hold all of the BlockingCollection elements. The array rank doesn't match. The array type is incompatible with the type of the BlockingCollection elements.</exception>
  public void CopyTo(T[] array, int index);

  /// <summary>Releases all resources used by the current instance of the `System.Collections.Concurrent.BlockingCollection` class.</summary>
  public void Dispose();

  /// <summary>Provides a consuming `System.Collections.Generic.IEnumerable` for items in the collection.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that removes and returns items from the collection.</returns>
  public IEnumerable<T> GetConsumingEnumerable();

  /// <summary>Provides a consuming `System.Collections.Generic.IEnumerable` for items in the collection.</summary>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed or the `System.Threading.CancellationTokenSource` that created `cancellationToken` has been disposed</exception>
  /// <returns>An `System.Collections.Generic.IEnumerable` that removes and returns items from the collection.</returns>
  public IEnumerable<T> GetConsumingEnumerable(CancellationToken cancellationToken);

  /// <summary>Removes an item from the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying collection was modified outside of this `System.Collections.Concurrent.BlockingCollection` instance, or the `System.Collections.Concurrent.BlockingCollection` is empty and has been marked as complete with regards to additions.</exception>
  /// <returns>The item that was removed from the collection.</returns>
  public T Take();

  /// <summary>Removes an item from the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <param name="cancellationToken">A token that can be used to cancel the "take" operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying collection was modified outside of this `System.Collections.Concurrent.BlockingCollection` instance, or the `System.Collections.Concurrent.BlockingCollection` is empty and has been marked as complete with regards to additions.</exception>
  /// <returns>The item that was removed from the collection.</returns>
  public T Take(CancellationToken cancellationToken);

  /// <summary>Takes an item from any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item that was removed from one of the collections.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element or `System.Collections.Concurrent.BlockingCollection.CompleteAdding` has been called on the collection.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one of the underlying collections was modified outside of its `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>The index of the collection in the `collections` array from which the item was removed.</returns>
  public static int TakeFromAny(BlockingCollection<T>[] collections, out T item);

  /// <summary>Takes an item from any one of the specified `System.Collections.Concurrent.BlockingCollection` instances while observing the specified cancellation token.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item that was removed from one of the collections.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one of the underlying collections was modified outside of its `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or `System.Collections.Concurrent.BlockingCollection.CompleteAdding` has been called on the collection.</exception>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <returns>The index of the collection in the `collections` array from which the item was removed.</returns>
  public static int TakeFromAny(BlockingCollection<T>[] collections, out T item, CancellationToken cancellationToken);

  /// <summary>Copies the items from the `System.Collections.Concurrent.BlockingCollection` instance into a new array.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <returns>An array containing copies of the elements of the collection.</returns>
  public T[] ToArray();

  /// <summary>Tries to add the specified item to the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <param name="item">The item to be added to the collection.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.BlockingCollection` has been marked as complete with regards to additions. -or- The underlying collection didn't accept the item.</exception>
  /// <returns>`true` if `item` could be added; otherwise, `false`. If the item is a duplicate, and the underlying collection does not accept duplicate items, then an `System.InvalidOperationException` is thrown.</returns>
  public bool TryAdd(T item);

  /// <summary>Tries to add the specified item to the `System.Collections.Concurrent.BlockingCollection` within the specified time period.</summary>
  /// <param name="item">The item to be added to the collection.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the collection to accept the item, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.BlockingCollection` has been marked as complete with regards to additions. -or- The underlying collection didn't accept the item.</exception>
  /// <returns>`true` if the `item` could be added to the collection within the specified time; otherwise, false. If the item is a duplicate, and the underlying collection does not accept duplicate items, then an `System.InvalidOperationException` is thrown.</returns>
  public bool TryAdd(T item, int millisecondsTimeout);

  /// <summary>Tries to add the specified item to the `System.Collections.Concurrent.BlockingCollection` within the specified time period, while observing a cancellation token.</summary>
  /// <param name="item">The item to be added to the collection.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the collection to accept the item, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed or the underlying `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.BlockingCollection` has been marked as complete with regards to additions. -or- The underlying collection didn't accept the item.</exception>
  /// <returns>`true` if the `item` could be added to the collection within the specified time; otherwise, false. If the item is a duplicate, and the underlying collection does not accept duplicate items, then an `System.InvalidOperationException` is thrown.</returns>
  public bool TryAdd(T item, int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Tries to add the specified item to the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <param name="item">The item to be added to the collection.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Collections.Concurrent.BlockingCollection` has been marked as complete with regards to additions. -or- The underlying collection didn't accept the item.</exception>
  /// <returns>`true` if the `item` could be added to the collection within the specified time span; otherwise, `false`.</returns>
  public bool TryAdd(T item, TimeSpan timeout);

  /// <summary>Tries to add the specified item to any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item to be added to one of the collections.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or at least one of collections has been marked as complete for adding.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one underlying collection didn't accept the item.</exception>
  /// <returns>The index of the collection in the `collections` array to which the item was added, or -1 if the item could not be added.</returns>
  public static int TryAddToAny(BlockingCollection<T>[] collections, T item);

  /// <summary>Tries to add the specified item to any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item to be added to one of the collections.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the collection to accept the item, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out. -or- The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or at least one of collections has been marked as complete for adding.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one underlying collection didn't accept the item.</exception>
  /// <returns>The index of the collection in the `collections` array to which the item was added, or -1 if the item could not be added.</returns>
  public static int TryAddToAny(BlockingCollection<T>[] collections, T item, int millisecondsTimeout);

  /// <summary>Tries to add the specified item to any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item to be added to one of the collections.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the collection to accept the item, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one underlying collection didn't accept the item.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out. -or- The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or at least one of collections has been marked as complete for adding.</exception>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <returns>The index of the collection in the `collections` array to which the item was added, or -1 if the item could not be added.</returns>
  public static int TryAddToAny(BlockingCollection<T>[] collections, T item, int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Tries to add the specified item to any one of the specified `System.Collections.Concurrent.BlockingCollection` instances while observing the specified cancellation token.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item to be added to one of the collections.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`. -or- The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element, or at least one of collections has been marked as complete for adding.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one underlying collection didn't accept the item.</exception>
  /// <returns>The index of the collection in the `collections` array to which the item was added, or -1 if the item could not be added.</returns>
  public static int TryAddToAny(BlockingCollection<T>[] collections, T item, TimeSpan timeout);

  /// <summary>Tries to remove an item from the `System.Collections.Concurrent.BlockingCollection`.</summary>
  /// <param name="item">The item to be removed from the collection.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying collection was modified outside of this `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>`true` if an item could be removed; otherwise, `false`.</returns>
  public bool TryTake(out T item);

  /// <summary>Tries to remove an item from the `System.Collections.Concurrent.BlockingCollection` in the specified time period.</summary>
  /// <param name="item">The item to be removed from the collection.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the item to be removed, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying collection was modified outside of this `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>`true` if an item could be removed from the collection within the specified time; otherwise, `false`.</returns>
  public bool TryTake(out T item, int millisecondsTimeout);

  /// <summary>Tries to remove an item from the `System.Collections.Concurrent.BlockingCollection` in the specified time period while observing a cancellation token.</summary>
  /// <param name="item">The item to be removed from the collection.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the item to be removed, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` has been canceled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed or the underlying `System.Threading.CancellationTokenSource` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying collection was modified outside this `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>`true` if an item could be removed from the collection within the specified time; otherwise, `false`.</returns>
  public bool TryTake(out T item, int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Tries to remove an item from the `System.Collections.Concurrent.BlockingCollection` in the specified time period.</summary>
  /// <param name="item">The item to be removed from the collection.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait for the item to be removed, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Collections.Concurrent.BlockingCollection` has been disposed.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out. -or- `timeout` is greater than `System.Int32.MaxValue`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The underlying collection was modified outside of this `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>`true` if an item could be removed from the collection within the specified time; otherwise, `false`.</returns>
  public bool TryTake(out T item, TimeSpan timeout);

  /// <summary>Tries to remove an item from any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item that was removed from one of the collections.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one of the underlying collections was modified outside of its `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>The index of the collection in the `collections` array from which the item was removed, or -1 if an item could not be removed.</returns>
  public static int TryTakeFromAny(BlockingCollection<T>[] collections, out T item);

  /// <summary>Tries to remove an item from any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections to remove an item from.</param>
  /// <param name="item">The item that was removed from one of the collections.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the item to be removed, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out. -or- The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one of the underlying collections was modified outside of its `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>The index of the collection in the `collections` array from which the item was removed, or -1 if an item could not be removed.</returns>
  public static int TryTakeFromAny(BlockingCollection<T>[] collections, out T item, int millisecondsTimeout);

  /// <summary>Tries to remove an item from any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections to remove an item from.</param>
  /// <param name="item">The item that was removed from one of the collections.</param>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the item to be removed, or `System.Threading.Timeout.Infinite` (-1) to wait indefinitely.</param>
  /// <param name="cancellationToken">A cancellation token to observe.</param>
  /// <exception cref="T:System.OperationCanceledException">The `System.Threading.CancellationToken` is canceled.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one of the underlying collections was modified outside of its `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` is a negative number other than -1, which represents an infinite time-out. -or- The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element.</exception>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <returns>The index of the collection in the `collections` array from which the item was removed, or -1 if an item could not be removed.</returns>
  public static int TryTakeFromAny(BlockingCollection<T>[] collections, out T item, int millisecondsTimeout, CancellationToken cancellationToken);

  /// <summary>Tries to remove an item from any one of the specified `System.Collections.Concurrent.BlockingCollection` instances.</summary>
  /// <param name="collections">The array of collections.</param>
  /// <param name="item">The item that was removed from one of the collections.</param>
  /// <param name="timeout">A `System.TimeSpan` that represents the number of milliseconds to wait, or a `System.TimeSpan` that represents -1 milliseconds to wait indefinitely.</param>
  /// <exception cref="T:System.ObjectDisposedException">At least one of the `System.Collections.Concurrent.BlockingCollection` instances has been disposed.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `collections` argument is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`timeout` is a negative number other than -1 milliseconds, which represents an infinite time-out -or- `timeout` is greater than `System.Int32.MaxValue`. -or- The count of `collections` is greater than the maximum size of 62 for STA and 63 for MTA.</exception>
  /// <exception cref="T:System.ArgumentException">The `collections` argument is a 0-length array or contains a null element.</exception>
  /// <exception cref="T:System.InvalidOperationException">At least one of the underlying collections was modified outside of its `System.Collections.Concurrent.BlockingCollection` instance.</exception>
  /// <returns>The index of the collection in the `collections` array from which the item was removed, or -1 if an item could not be removed.</returns>
  public static int TryTakeFromAny(BlockingCollection<T>[] collections, out T item, TimeSpan timeout);
}
