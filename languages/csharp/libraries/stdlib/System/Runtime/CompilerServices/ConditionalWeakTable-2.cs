using System.Runtime.CompilerServices;

/// <summary>Enables compilers to dynamically attach object fields to managed objects.</summary>
public class ConditionalWeakTable<TKey,TValue> {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.ConditionalWeakTable` class.</summary>
  public ConditionalWeakTable();

  /// <summary>Adds a key to the table.</summary>
  /// <param name="key">The key to add. `key` represents the object to which the property is attached.</param>
  /// <param name="value">The key's property value.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`key` already exists.</exception>
  public void Add(TKey key, TValue value);

  /// <summary>Adds the key and value if the key doesn't exist, or updates the existing key's value if it does exist.</summary>
  /// <param name="key">The key to add or update. May not be `null`.</param>
  /// <param name="value">The value to associate with `key`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  public void AddOrUpdate(TKey key, TValue value);

  /// <summary>Clears all the key/value pairs.</summary>
  public void Clear();

  /// <summary>Searches for a specified key in the table and returns the corresponding value. If the key does not exist in the table, the method adds the given value and binds it to the specified key.</summary>
  /// <param name="key">The key of the value to find. It cannot be `null`.</param>
  /// <param name="value">The value to add and bind to `TKey`, if one does not exist already.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>The value bound to `TKey` in the current `System.Runtime.CompilerServices.ConditionalWeakTable` instance, after the method completes.</returns>
  public TValue GetOrAdd(TKey key, TValue value);

  /// <summary>Searches for a specified key in the table and returns the corresponding value. If the key does not exist in the table, the method invokes the supplied factory to create a value that is bound to the specified key.</summary>
  /// <param name="key">The key of the value to find. It cannot be `null`.</param>
  /// <param name="valueFactory">The callback that creates a value for key, if one does not exist already. It cannot be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `valueFactory` is `null`.</exception>
  /// <returns>The value bound to `TKey` in the current `System.Runtime.CompilerServices.ConditionalWeakTable` instance, after the method completes.</returns>
  public TValue GetOrAdd(TKey key, Func<TKey,TValue> valueFactory);

  /// <summary>Searches for a specified key in the table and returns the corresponding value. If the key does not exist in the table, the method invokes the supplied factory to create a value that is bound to the specified key.</summary>
  /// <param name="key">The key of the value to find. It cannot be `null`.</param>
  /// <param name="valueFactory">The callback that creates a value for key, if one does not exist already. It cannot be `null`.</param>
  /// <param name="factoryArgument">The additional argument to supply to `valueFactory` upon invocation.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` or `valueFactory` is `null`.</exception>
  /// <returns>The value bound to `TKey` in the current `System.Runtime.CompilerServices.ConditionalWeakTable` instance, after the method completes.</returns>
  public TValue GetOrAdd<TArg>(TKey key, Func<TKey,TArg,TValue> valueFactory, TArg factoryArgument);

  /// <summary>Atomically searches for a specified key in the table and returns the corresponding value. If the key does not exist in the table, the method invokes the parameterless constructor of the class that represents the table's value to create a value that is bound to the specified key.</summary>
  /// <param name="key">The key to search for. `key` represents the object to which the property is attached.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">The class that represents the table's value does not define a parameterless constructor. Note: In the .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MissingMemberException`, instead.</exception>
  /// <returns>The value that corresponds to `key`, if `key` already exists in the table; otherwise, a new value created by the parameterless constructor of the class defined by the `TValue` generic type parameter.</returns>
  public TValue GetOrCreateValue(TKey key);

  /// <summary>Call `GetValue(key, createValueCallback)` to obtain a `TValue` value.</summary>
  public TValue GetValue(TKey key, CreateValueCallback<TKey,TValue> createValueCallback);

  /// <summary>Removes a key and its value from the table.</summary>
  /// <param name="key">The key to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the key is found and removed; otherwise, `false`.</returns>
  public bool Remove(TKey key);

  /// <summary>Removes a key and its value from the table, and returns the removed value if it was present.</summary>
  /// <param name="key">The key to remove.</param>
  /// <param name="value">When this method returns, contains the value removed from the table, if it was present.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the key is found and removed; otherwise, `false`.</returns>
  public bool Remove(TKey key, out TValue value);

  /// <summary>Adds a key to the table if it doesn't already exist.</summary>
  /// <param name="key">The key to add.</param>
  /// <param name="value">The key's property value.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the key/value pair was added; `false` if the table already contained the key.</returns>
  public bool TryAdd(TKey key, TValue value);

  /// <summary>Gets the value of the specified key.</summary>
  /// <param name="key">The key that represents an object with an attached property.</param>
  /// <param name="value">When this method returns, contains the attached property value. If `key` is not found, `value` contains the default value.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if `key` is found; otherwise, `false`.</returns>
  public bool TryGetValue(TKey key, out TValue value);

  /// <summary>Represents a method that creates a non-default value to add as part of a key/value pair to a `System.Runtime.CompilerServices.ConditionalWeakTable` object.</summary>
  /// <param name="key">The key that belongs to the value to create.</param>
  /// <returns>An instance of a reference type that represents the value to attach to the specified key.</returns>
  public class CreateValueCallback<TKey,TValue> : MulticastDelegate {

    /// <summary>Call `new CreateValueCallback(object, method)`.</summary>
    public CreateValueCallback(object object, IntPtr method);

    /// <summary>Call `Invoke(key)` to obtain a `TValue` value.</summary>
    public TValue Invoke(TKey key);

    /// <summary>Call `BeginInvoke(key, callback, object)` to obtain a `IAsyncResult` value.</summary>
    public IAsyncResult BeginInvoke(TKey key, AsyncCallback callback, object object);

    /// <summary>Call `EndInvoke(result)` to obtain a `TValue` value.</summary>
    public TValue EndInvoke(IAsyncResult result);
  }
}
