using System.Net;

/// <summary>Provides a collection container for instances of the `System.Net.Cookie` class.</summary>
public class CookieCollection {

  /// <summary>Gets the number of cookies contained in a `System.Net.CookieCollection`.</summary>
  /// <returns>The number of cookies contained in a `System.Net.CookieCollection`.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether a `System.Net.CookieCollection` is read-only.</summary>
  /// <returns>`true` if this is a read-only `System.Net.CookieCollection`; otherwise, `false`. The default is `true`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value that indicates whether access to a `System.Net.CookieCollection` is thread safe.</summary>
  /// <returns>`true` if access to the `System.Net.CookieCollection` is thread safe; otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets the `System.Net.Cookie` with a specific index from a `System.Net.CookieCollection`.</summary>
  /// <param name="index">The zero-based index of the `System.Net.Cookie` to be found.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or `index` is greater than or equal to `System.Net.CookieCollection.Count`.</exception>
  /// <returns>A `System.Net.Cookie` with a specific index from a `System.Net.CookieCollection`.</returns>
  public Cookie Item { get; }

  /// <summary>Gets the `System.Net.Cookie` with a specific name from a `System.Net.CookieCollection`.</summary>
  /// <param name="name">The name of the `System.Net.Cookie` to be found.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The `System.Net.Cookie` with a specific name from a `System.Net.CookieCollection`.</returns>
  public Cookie Item { get; }

  /// <summary>Gets an object to synchronize access to the `System.Net.CookieCollection`.</summary>
  /// <returns>An object to synchronize access to the `System.Net.CookieCollection`.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Net.CookieCollection` class.</summary>
  public CookieCollection();

  /// <summary>Adds a `System.Net.Cookie` to a `System.Net.CookieCollection`.</summary>
  /// <param name="cookie">The `System.Net.Cookie` to be added to a `System.Net.CookieCollection`.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookie` is `null`.</exception>
  public void Add(Cookie cookie);

  /// <summary>Adds the contents of a `System.Net.CookieCollection` to the current instance.</summary>
  /// <param name="cookies">The `System.Net.CookieCollection` to be added.</param>
  /// <exception cref="T:System.ArgumentNullException">`cookies` is `null`.</exception>
  public void Add(CookieCollection cookies);

  /// <summary>Removes all elements from the `System.Net.CookieCollection` object.</summary>
  public void Clear();

  /// <summary>Determines whether the specified cookie is in the `System.Net.CookieCollection`.</summary>
  /// <param name="cookie">The cookie to locate in the `System.Net.CookieCollection`.</param>
  /// <returns>`true` if the specified cookie is found in the `System.Net.CookieCollection`; otherwise, `false`.</returns>
  public bool Contains(Cookie cookie);

  /// <summary>Copies the elements of a `System.Net.CookieCollection` to the specified array, starting at a particular index.</summary>
  /// <param name="array">The target array to which the `System.Net.CookieCollection` will be copied.</param>
  /// <param name="index">The zero-based index in the target array where copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in this `System.Net.CookieCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The elements in this `System.Net.CookieCollection` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Copies the elements of this `System.Net.CookieCollection` to a `System.Net.Cookie` array starting at the specified index of the target array.</summary>
  /// <param name="array">The target `System.Net.Cookie` array to which the `System.Net.CookieCollection` will be copied.</param>
  /// <param name="index">The zero-based index in the target array where copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in this `System.Net.CookieCollection` is greater than the available space from `index` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The elements in this `System.Net.CookieCollection` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Cookie[] array, int index);

  /// <summary>Gets an enumerator that can iterate through a `System.Net.CookieCollection`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for this collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Removes the specified cookie from the `System.Net.CookieCollection`.</summary>
  /// <param name="cookie">The cookie to remove from the `System.Net.CookieCollection`.</param>
  /// <returns>`true` if `cookie` was successfully removed from the `System.Net.CookieCollection`; otherwise, `false`. This method also returns `false` if item is not found in the original collection.</returns>
  public bool Remove(Cookie cookie);
}
