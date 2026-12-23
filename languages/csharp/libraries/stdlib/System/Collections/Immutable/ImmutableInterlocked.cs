using System.Collections.Immutable;

/// <summary>Contains interlocked exchange mechanisms for immutable collections. NuGet package: System.Collections.Immutable (about immutable collections and how to install)</summary>
public class ImmutableInterlocked {

  /// <summary>Obtains the value from a dictionary after having added it or updated an existing entry.</summary>
  /// <param name="location">The variable or field to atomically update if the specified is not in the dictionary.</param>
  /// <param name="key">The key for the value to add or update.</param>
  /// <param name="addValueFactory">The function that receives the key and returns a new value to add to the dictionary when no value previously exists.</param>
  /// <param name="updateValueFactory">The function that receives the key and prior value and returns the new value with which to update the dictionary.</param>
  /// <returns>The added or updated value.</returns>
  public static TValue AddOrUpdate<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, Func<TKey,TValue> addValueFactory, Func<TKey,TValue,TValue> updateValueFactory);

  /// <summary>Obtains the value from a dictionary after having added it or updated an existing entry.</summary>
  /// <param name="location">The variable or field to atomically update if the specified is not in the dictionary.</param>
  /// <param name="key">The key for the value to add or update.</param>
  /// <param name="addValue">The value to use if no previous value exists.</param>
  /// <param name="updateValueFactory">The function that receives the key and prior value and returns the new value with which to update the dictionary.</param>
  /// <returns>The added or updated value.</returns>
  public static TValue AddOrUpdate<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, TValue addValue, Func<TKey,TValue,TValue> updateValueFactory);

  /// <summary>Atomically enqueues an element to the end of a queue.</summary>
  /// <param name="location">The variable or field to atomically update.</param>
  /// <param name="value">The value to enqueue.</param>
  public static void Enqueue<T>(ref ImmutableQueue<T> location, T value);

  /// <summary>Gets the value for the specified key from the dictionary, or if the key was not found, adds a new value to the dictionary.</summary>
  /// <param name="location">The variable or field to atomically update if the specified is not in the dictionary.</param>
  /// <param name="key">The key for the value to retrieve or add.</param>
  /// <param name="valueFactory">The function to execute to obtain the value to insert into the dictionary if the key is not found. This delegate will not be invoked more than once.</param>
  /// <returns>The value at the specified key or `valueFactory` if the key was not present.</returns>
  public static TValue GetOrAdd<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, Func<TKey,TValue> valueFactory);

  /// <summary>Gets the value for the specified key from the dictionary, or if the key was not found, adds a new value to the dictionary.</summary>
  /// <param name="location">The variable or field to atomically update if the specified key is not in the dictionary.</param>
  /// <param name="key">The key for the value to get or add.</param>
  /// <param name="value">The value to add to the dictionary if the key isn't found.</param>
  /// <returns>The value at the specified key, if present.</returns>
  public static TValue GetOrAdd<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, TValue value);

  /// <summary>Gets the value for the specified key from the dictionary, or if the key was not found, adds a new value to the dictionary.</summary>
  /// <param name="location">The variable or field to update if the specified is not in the dictionary.</param>
  /// <param name="key">The key for the value to retrieve or add.</param>
  /// <param name="valueFactory">The function to execute to obtain the value to insert into the dictionary if the key is not found.</param>
  /// <param name="factoryArgument">The argument to pass to the value factory.</param>
  /// <returns>The value at the specified key or `valueFactory` if the key was not present.</returns>
  public static TValue GetOrAdd<TKey,TValue,TArg>(ref ImmutableDictionary<TKey,TValue> location, TKey key, Func<TKey,TArg,TValue> valueFactory, TArg factoryArgument);

  /// <summary>Compares two immutable arrays for equality and, if they are equal, replaces one of the arrays.</summary>
  /// <param name="location">The destination, whose value is compared with `comparand` and possibly replaced.</param>
  /// <param name="value">The value that replaces the destination value if the comparison results in equality.</param>
  /// <param name="comparand">The value that is compared to the value at `location`.</param>
  /// <returns>The original value in `location`.</returns>
  public static ImmutableArray<T> InterlockedCompareExchange<T>(ref ImmutableArray<T> location, ImmutableArray<T> value, ImmutableArray<T> comparand);

  /// <summary>Sets an array to the specified array and returns a reference to the original array, as an atomic operation.</summary>
  /// <param name="location">The array to set to the specified value.</param>
  /// <param name="value">The value to which the `location` parameter is set.</param>
  /// <returns>The original value of `location`.</returns>
  public static ImmutableArray<T> InterlockedExchange<T>(ref ImmutableArray<T> location, ImmutableArray<T> value);

  /// <summary>Sets an array to the specified array if the array has not been initialized.</summary>
  /// <param name="location">The array to set to the specified value.</param>
  /// <param name="value">The value to which the `location` parameter is set, if it's not initialized.</param>
  /// <returns>`true` if the array was assigned the specified value; otherwise, `false`.</returns>
  public static bool InterlockedInitialize<T>(ref ImmutableArray<T> location, ImmutableArray<T> value);

  /// <summary>Pushes a new element onto the stack.</summary>
  /// <param name="location">The stack to update.</param>
  /// <param name="value">The value to push on the stack.</param>
  public static void Push<T>(ref ImmutableStack<T> location, T value);

  /// <summary>Adds the specified key and value to the dictionary if the key is not in the dictionary.</summary>
  /// <param name="location">The dictionary to update with the specified key and value.</param>
  /// <param name="key">The key to add, if is not already defined in the dictionary.</param>
  /// <param name="value">The value to add.</param>
  /// <returns>`true` if the key is not in the dictionary; otherwise, `false`.</returns>
  public static bool TryAdd<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, TValue value);

  /// <summary>Atomically removes and returns the specified element at the head of the queue, if the queue is not empty.</summary>
  /// <param name="location">The variable or field to atomically update.</param>
  /// <param name="value">Set to the value from the head of the queue, if the queue not empty.</param>
  /// <returns>`true` if the queue is not empty and the head element is removed; otherwise, `false`.</returns>
  public static bool TryDequeue<T>(ref ImmutableQueue<T> location, out T value);

  /// <summary>Removes an element from the top of the stack, if there is an element to remove.</summary>
  /// <param name="location">The stack to update.</param>
  /// <param name="value">Receives the value removed from the stack, if the stack is not empty.</param>
  /// <returns>`true` if an element is removed from the stack; otherwise, `false`.</returns>
  public static bool TryPop<T>(ref ImmutableStack<T> location, out T value);

  /// <summary>Removes the element with the specified key, if the key exists.</summary>
  /// <param name="location">The dictionary to update.</param>
  /// <param name="key">The key to remove.</param>
  /// <param name="value">Receives the value of the removed item, if the dictionary is not empty.</param>
  /// <returns>`true` if the key was found and removed; otherwise, `false`.</returns>
  public static bool TryRemove<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, out TValue value);

  /// <summary>Sets the specified key to the specified value if the specified key already is set to a specific value.</summary>
  /// <param name="location">The dictionary to update.</param>
  /// <param name="key">The key to update.</param>
  /// <param name="newValue">The new value to set.</param>
  /// <param name="comparisonValue">The current value for `key` in order for the update to succeed.</param>
  /// <returns>`true` if `key` and `comparisonValue` are present in the dictionary and comparison was updated to `newValue`; otherwise, `false`.</returns>
  public static bool TryUpdate<TKey,TValue>(ref ImmutableDictionary<TKey,TValue> location, TKey key, TValue newValue, TValue comparisonValue);

  /// <summary>Mutates a value in-place with optimistic locking transaction semantics via a specified transformation function. The transformation is retried as many times as necessary to win the optimistic locking race.</summary>
  /// <param name="location">The variable or field to be changed, which may be accessed by multiple threads.</param>
  /// <param name="transformer">A function that mutates the value. This function should be side-effect free, as it may run multiple times when races occur with other threads.</param>
  /// <returns>`true` if the location's value is changed by applying the result of the `transformer` function; `false` if the location's value remained the same because the last invocation of `transformer` returned the existing value.</returns>
  public static bool Update<T>(ref T location, Func<T,T> transformer);

  /// <summary>Mutates a value in-place with optimistic locking transaction semantics via a specified transformation function. The transformation is retried as many times as necessary to win the optimistic locking race.</summary>
  /// <param name="location">The variable or field to be changed, which may be accessed by multiple threads.</param>
  /// <param name="transformer">A function that mutates the value. This function should be side-effect free, as it may run multiple times when races occur with other threads.</param>
  /// <param name="transformerArgument">The argument to pass to `transformer`.</param>
  /// <returns>`true` if the location's value is changed by applying the result of the `transformer` function; `false` if the location's value remained the same because the last invocation of `transformer` returned the existing value.</returns>
  public static bool Update<T,TArg>(ref T location, Func<T,TArg,T> transformer, TArg transformerArgument);

  /// <summary>Mutates an immutable array in-place with optimistic locking transaction semantics via a specified transformation function. The transformation is retried as many times as necessary to win the optimistic locking race.</summary>
  /// <param name="location">The immutable array to be changed.</param>
  /// <param name="transformer">A function that produces the new array from the old. This function should be side-effect free, as it may run multiple times when races occur with other threads.</param>
  /// <returns>`true` if the location's value is changed by applying the result of the `transformer` function; `false` if the location's value remained the same because the last invocation of `transformer` returned the existing value.</returns>
  public static bool Update<T>(ref ImmutableArray<T> location, Func<ImmutableArray<T>,ImmutableArray<T>> transformer);

  /// <summary>Mutates an immutable array in-place with optimistic locking transaction semantics via a specified transformation function. The transformation is retried as many times as necessary to win the optimistic locking race.</summary>
  /// <param name="location">The immutable array to be changed.</param>
  /// <param name="transformer">A function that produces the new array from the old. This function should be side-effect free, as it may run multiple times when races occur with other threads.</param>
  /// <param name="transformerArgument">The argument to pass to `transformer`.</param>
  /// <returns>`true` if the location's value is changed by applying the result of the `transformer` function; `false` if the location's value remained the same because the last invocation of `transformer` returned the existing value.</returns>
  public static bool Update<T,TArg>(ref ImmutableArray<T> location, Func<ImmutableArray<T>,TArg,ImmutableArray<T>> transformer, TArg transformerArgument);
}
