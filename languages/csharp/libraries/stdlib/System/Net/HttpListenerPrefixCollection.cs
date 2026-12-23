using System.Net;

/// <summary>Represents the collection used to store Uniform Resource Identifier (URI) prefixes for `System.Net.HttpListener` objects.</summary>
public class HttpListenerPrefixCollection {

  /// <summary>Gets the number of prefixes contained in the collection.</summary>
  /// <returns>An `System.Int32` that contains the number of prefixes in this collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether access to the collection is read-only.</summary>
  /// <returns>Always returns `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value that indicates whether access to the collection is synchronized (thread-safe).</summary>
  /// <returns>This property always returns `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Adds a Uniform Resource Identifier (URI) prefix to the collection.</summary>
  /// <param name="uriPrefix">A `System.String` that identifies the URI information that is compared in incoming requests. The prefix must be terminated with a forward slash ("/").</param>
  /// <exception cref="T:System.ArgumentNullException">`uriPrefix` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`uriPrefix` does not use the http:// or https:// scheme. These are the only schemes supported for `System.Net.HttpListener` objects. -or- `uriPrefix` is not a correctly formatted URI prefix. Make sure the string is terminated with a "/".</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.HttpListener` associated with this collection is closed.</exception>
  /// <exception cref="T:System.Net.HttpListenerException">A Windows function call failed. Check the exception's `System.Net.HttpListenerException.ErrorCode` property to determine the cause of the exception. This exception is thrown if another `System.Net.HttpListener` has already added the prefix `uriPrefix`.</exception>
  public void Add(string uriPrefix);

  /// <summary>Removes all the Uniform Resource Identifier (URI) prefixes from the collection.</summary>
  /// <exception cref="T:System.Net.HttpListenerException">A Windows function call failed. Check the exception's `System.Net.HttpListenerException.ErrorCode` property to determine the cause of the exception.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.HttpListener` associated with this collection is closed.</exception>
  public void Clear();

  /// <summary>Returns a `System.Boolean` value that indicates whether the specified prefix is contained in the collection.</summary>
  /// <param name="uriPrefix">A `System.String` that contains the Uniform Resource Identifier (URI) prefix to test.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriPrefix` is `null`.</exception>
  /// <returns>`true` if this collection contains the prefix specified by `uriPrefix`; otherwise, `false`.</returns>
  public bool Contains(string uriPrefix);

  /// <summary>Copies the contents of an `System.Net.HttpListenerPrefixCollection` to the specified array.</summary>
  /// <param name="array">The one dimensional `System.Array` that receives the Uniform Resource Identifier (URI) prefix strings in this collection.</param>
  /// <param name="offset">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentException">`array` has more than one dimension.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">This collection contains more elements than can be stored in `array` starting at `offset`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.HttpListener` associated with this collection is closed.</exception>
  /// <exception cref="T:System.InvalidCastException">`array` cannot store string values.</exception>
  public void CopyTo(Array array, int offset);

  /// <summary>Copies the contents of an `System.Net.HttpListenerPrefixCollection` to the specified string array.</summary>
  /// <param name="array">The one dimensional string array that receives the Uniform Resource Identifier (URI) prefix strings in this collection.</param>
  /// <param name="offset">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentException">`array` has more than one dimension.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">This collection contains more elements than can be stored in `array` starting at `offset`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.HttpListener` associated with this collection is closed.</exception>
  public void CopyTo(string[] array, int offset);

  /// <summary>Returns an object that can be used to iterate through the collection.</summary>
  /// <returns>An object that implements the `System.Collections.IEnumerator` interface and provides access to the strings in this collection.</returns>
  public IEnumerator<string> GetEnumerator();

  /// <summary>Removes the specified Uniform Resource Identifier (URI) from the list of prefixes handled by the `System.Net.HttpListener` object.</summary>
  /// <param name="uriPrefix">A `System.String` that contains the URI prefix to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`uriPrefix` is `null`.</exception>
  /// <exception cref="T:System.Net.HttpListenerException">A Windows function call failed. To determine the cause of the exception, check the exception's error code.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The `System.Net.HttpListener` associated with this collection is closed.</exception>
  /// <returns>`true` if the `uriPrefix` was found in the `System.Net.HttpListenerPrefixCollection` and removed; otherwise `false`.</returns>
  public bool Remove(string uriPrefix);
}
