using System.Buffers;

/// <summary>Provides a resource pool that enables reusing instances of type T[].</summary>
public class ArrayPool<T> {

  /// <summary>Gets a shared `System.Buffers.ArrayPool` instance.</summary>
  /// <returns>A shared `System.Buffers.ArrayPool` instance.</returns>
  public static ArrayPool<T> Shared { get; }

  /// <summary>Creates a new instance of the `System.Buffers.ArrayPool` class.</summary>
  /// <returns>A new instance of the `System.Buffers.ArrayPool` class.</returns>
  public static ArrayPool<T> Create();

  /// <summary>Creates a new instance of the `System.Buffers.ArrayPool` class using the specified configuration.</summary>
  /// <param name="maxArrayLength">The maximum length of an array instance that may be stored in the pool.</param>
  /// <param name="maxArraysPerBucket">The maximum number of array instances that may be stored in each bucket in the pool. The pool groups arrays of similar lengths into buckets for faster access.</param>
  /// <returns>A new instance of the `System.Buffers.ArrayPool` class with the specified configuration.</returns>
  public static ArrayPool<T> Create(int maxArrayLength, int maxArraysPerBucket);

  /// <summary>Retrieves a buffer that is at least the requested length.</summary>
  /// <param name="minimumLength">The minimum length of the array.</param>
  /// <returns>An array of type T that is at least `minimumLength` in length.</returns>
  public T[] Rent(int minimumLength);

  /// <summary>Returns an array to the pool that was previously obtained using the `System.Buffers.ArrayPool.Rent(System.Int32)` method on the same `System.Buffers.ArrayPool` instance.</summary>
  /// <param name="array">A buffer to return to the pool that was previously obtained using the `System.Buffers.ArrayPool.Rent(System.Int32)` method.</param>
  /// <param name="clearArray">Indicates whether the contents of the buffer should be cleared before reuse. If `clearArray` is set to `true`, and if the pool will store the buffer to enable subsequent reuse, the `System.Buffers.ArrayPool.Return([],System.Boolean)` method will clear the `array` of its contents so that a subsequent caller using the `System.Buffers.ArrayPool.Rent(System.Int32)` method will not see the content of the previous caller. If `clearArray` is set to `false` or if the pool will release the buffer, the array's contents are left unchanged.</param>
  public void Return(T[] array, bool clearArray = false);
}
