using System.Net;

/// <summary>Contains protocol headers associated with a request or response.</summary>
public class WebHeaderCollection : NameValueCollection {

  /// <summary>Gets all header names (keys) in the collection.</summary>
  /// <returns>An array of type `System.String` containing all header names in a Web request.</returns>
  public string[] AllKeys { get; }

  /// <summary>Gets the number of headers in the collection.</summary>
  /// <returns>An `System.Int32` indicating the number of headers in a request.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the specified request header.</summary>
  /// <param name="header">The request header value.</param>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpRequestHeader`.</exception>
  /// <returns>A `System.String` instance containing the specified header value.</returns>
  public string Item { get; set; }

  /// <summary>Gets or sets the specified response header.</summary>
  /// <param name="header">The response header value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpResponseHeader`.</exception>
  /// <returns>A `System.String` instance containing the specified header.</returns>
  public string Item { get; set; }

  /// <summary>Gets the collection of header names (keys) in the collection.</summary>
  /// <returns>A `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection` containing all header names in a Web request.</returns>
  public KeysCollection Keys { get; }

  /// <summary>Initializes a new instance of the `System.Net.WebHeaderCollection` class.</summary>
  public WebHeaderCollection();

  /// <summary>Inserts the specified header with the specified value into the collection.</summary>
  /// <param name="header">The header to add to the collection.</param>
  /// <param name="value">The content of the header.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpRequestHeader`.</exception>
  public void Add(HttpRequestHeader header, string value);

  /// <summary>Inserts the specified header with the specified value into the collection.</summary>
  /// <param name="header">The header to add to the collection.</param>
  /// <param name="value">The content of the header.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpResponseHeader`.</exception>
  public void Add(HttpResponseHeader header, string value);

  /// <summary>Inserts the specified header into the collection.</summary>
  /// <param name="header">The header to add, with the name and value separated by a colon.</param>
  /// <exception cref="T:System.ArgumentNullException">`header` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentException">`header` does not contain a colon (:) character. -or- The length of the value portion of `header` is greater than 65535. -or- The name part of `header` is `System.String.Empty` or contains invalid characters. -or- `header` is a restricted header that should be set with a property. -or- The value part of `header` contains invalid characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of the string after the colon (:) is greater than 65535.</exception>
  public void Add(string header);

  /// <summary>Inserts a header with the specified name and value into the collection.</summary>
  /// <param name="name">The header to add to the collection.</param>
  /// <param name="value">The content of the header.</param>
  /// <exception cref="T:System.ArgumentException">`name` is `null`, `System.String.Empty`, or contains invalid characters. -or- `name` is a restricted header that must be set with a property setting. -or- `value` contains invalid characters.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  public void Add(string name, string value);

  /// <summary>Removes all headers from the collection.</summary>
  public void Clear();

  /// <summary>Gets the value of a particular header in the collection, specified by an index into the collection.</summary>
  /// <param name="index">The zero-based index of the key to get from the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is negative. -or- `index` exceeds the size of the collection.</exception>
  /// <returns>A `System.String` containing the value of the specified header.</returns>
  public string Get(int index);

  /// <summary>Gets the value of a particular header in the collection, specified by the name of the header.</summary>
  /// <param name="name">The name of the Web header.</param>
  /// <returns>A `System.String` holding the value of the specified header.</returns>
  public string Get(string name);

  /// <summary>Returns an enumerator that can iterate through the `System.Net.WebHeaderCollection` instance.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Net.WebHeaderCollection`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Gets the header name at the specified position in the collection.</summary>
  /// <param name="index">The zero-based index of the key to get from the collection.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is negative. -or- `index` exceeds the size of the collection.</exception>
  /// <returns>A `System.String` holding the header name.</returns>
  public string GetKey(int index);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` with the data needed to serialize the target object.</summary>
  /// <param name="serializationInfo">The `System.Runtime.Serialization.SerializationInfo` to populate with data.</param>
  /// <param name="streamingContext">A `System.Runtime.Serialization.StreamingContext` that specifies the destination for this serialization.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);

  /// <summary>Gets an array of header values stored in the `index` position of the header collection.</summary>
  /// <param name="index">The header index to return.</param>
  /// <returns>An array of header strings.</returns>
  public string[] GetValues(int index);

  /// <summary>Gets an array of header values stored in a header.</summary>
  /// <param name="header">The header to return.</param>
  /// <returns>An array of header strings.</returns>
  public string[] GetValues(string header);

  /// <summary>Tests whether the specified HTTP header can be set for the request.</summary>
  /// <param name="headerName">The header to test.</param>
  /// <exception cref="T:System.ArgumentNullException">`headerName` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentException">`headerName` contains invalid characters.</exception>
  /// <returns>`true` if the header is restricted; otherwise `false`.</returns>
  public static bool IsRestricted(string headerName);

  /// <summary>Tests whether the specified HTTP header can be set for the request or the response.</summary>
  /// <param name="headerName">The header to test.</param>
  /// <param name="response">`true` to test the response; `false` to test the request.</param>
  /// <exception cref="T:System.ArgumentNullException">`headerName` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentException">`headerName` contains invalid characters.</exception>
  /// <returns>`true` if the header is restricted; otherwise, `false`.</returns>
  public static bool IsRestricted(string headerName, bool response);

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and raises the deserialization event when the deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  public void OnDeserialization(object sender);

  /// <summary>Removes the specified header from the collection.</summary>
  /// <param name="header">The `System.Net.HttpRequestHeader` instance to remove from the collection.</param>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpRequestHeader`.</exception>
  public void Remove(HttpRequestHeader header);

  /// <summary>Removes the specified header from the collection.</summary>
  /// <param name="header">The `System.Net.HttpResponseHeader` instance to remove from the collection.</param>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpResponseHeader`.</exception>
  public void Remove(HttpResponseHeader header);

  /// <summary>Removes the specified header from the collection.</summary>
  /// <param name="name">The name of the header to remove from the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null``System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is a restricted header. -or- `name` contains invalid characters.</exception>
  public void Remove(string name);

  /// <summary>Sets the specified header to the specified value.</summary>
  /// <param name="header">The `System.Net.HttpRequestHeader` value to set.</param>
  /// <param name="value">The content of the header to set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpRequestHeader`.</exception>
  public void Set(HttpRequestHeader header, string value);

  /// <summary>Sets the specified header to the specified value.</summary>
  /// <param name="header">The `System.Net.HttpResponseHeader` value to set.</param>
  /// <param name="value">The content of the header to set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  /// <exception cref="T:System.InvalidOperationException">This `System.Net.WebHeaderCollection` instance does not allow instances of `System.Net.HttpResponseHeader`.</exception>
  public void Set(HttpResponseHeader header, string value);

  /// <summary>Sets the specified header to the specified value.</summary>
  /// <param name="name">The header to set.</param>
  /// <param name="value">The content of the header to set.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null` or `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">.NET Framework and .NET Core versions 2.0 - 3.1 only: The length of `value` is greater than 65535.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is a restricted header. -or- `name` or `value` contain invalid characters.</exception>
  public void Set(string name, string value);

  /// <summary>Converts the `System.Net.WebHeaderCollection` to a byte array.</summary>
  /// <returns>A `System.Byte` array holding the header collection.</returns>
  public byte[] ToByteArray();

  /// <summary>This method is obsolete.</summary>
  /// <returns>The `System.String` representation of the collection.</returns>
  public string ToString();
}
