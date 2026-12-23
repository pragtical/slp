using System.Net.Http.Json;

/// <summary>Contains extension methods to send and receive HTTP content as JSON.</summary>
public class HttpClientJsonExtensions {

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> DeleteFromJsonAsync(HttpClient client, string requestUri, Type type, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="context">The JsonSerializerContext used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> DeleteFromJsonAsync(HttpClient client, string requestUri, Type type, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> DeleteFromJsonAsync(HttpClient client, string requestUri, Type type, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> DeleteFromJsonAsync(HttpClient client, Uri requestUri, Type type, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="context">The JsonSerializerContext used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> DeleteFromJsonAsync(HttpClient client, Uri requestUri, Type type, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> DeleteFromJsonAsync(HttpClient client, Uri requestUri, Type type, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> DeleteFromJsonAsync<TValue>(HttpClient client, string requestUri, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> DeleteFromJsonAsync<TValue>(HttpClient client, string requestUri, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> DeleteFromJsonAsync<TValue>(HttpClient client, string requestUri, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> DeleteFromJsonAsync<TValue>(HttpClient client, Uri requestUri, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> DeleteFromJsonAsync<TValue>(HttpClient client, Uri requestUri, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a DELETE request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> DeleteFromJsonAsync<TValue>(HttpClient client, Uri requestUri, CancellationToken cancellationToken = default);

  /// <summary>Sends an `HTTP GET` request to the specified `requestUri` and returns the value that results from deserializing the response body as JSON in an async enumerable operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> GetFromJsonAsAsyncEnumerable<TValue>(HttpClient client, string requestUri, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends an `HTTP GET`request to the specified `requestUri` and returns the value that results from deserializing the response body as JSON in an async enumerable operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the behavior during deserialization.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> GetFromJsonAsAsyncEnumerable<TValue>(HttpClient client, string requestUri, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends an `HTTP GET`request to the specified `requestUri` and returns the value that results from deserializing the response body as JSON in an async enumerable operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> GetFromJsonAsAsyncEnumerable<TValue>(HttpClient client, string requestUri, CancellationToken cancellationToken = default);

  /// <summary>Sends an `HTTP GET`request to the specified `requestUri` and returns the value that results from deserializing the response body as JSON in an async enumerable operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> GetFromJsonAsAsyncEnumerable<TValue>(HttpClient client, Uri requestUri, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends an `HTTP GET`request to the specified `requestUri` and returns the value that results from deserializing the response body as JSON in an async enumerable operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the behavior during deserialization.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> GetFromJsonAsAsyncEnumerable<TValue>(HttpClient client, Uri requestUri, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends an `HTTP GET`request to the specified `requestUri` and returns the value that results from deserializing the response body as JSON in an async enumerable operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> GetFromJsonAsAsyncEnumerable<TValue>(HttpClient client, Uri requestUri, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> GetFromJsonAsync(HttpClient client, string requestUri, Type type, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="context">The JsonSerializerContext used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> GetFromJsonAsync(HttpClient client, string requestUri, Type type, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> GetFromJsonAsync(HttpClient client, string requestUri, Type type, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> GetFromJsonAsync(HttpClient client, Uri requestUri, Type type, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="context">The JsonSerializerContext used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> GetFromJsonAsync(HttpClient client, Uri requestUri, Type type, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> GetFromJsonAsync(HttpClient client, Uri requestUri, Type type, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> GetFromJsonAsync<TValue>(HttpClient client, string requestUri, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> GetFromJsonAsync<TValue>(HttpClient client, string requestUri, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> GetFromJsonAsync<TValue>(HttpClient client, string requestUri, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> GetFromJsonAsync<TValue>(HttpClient client, Uri requestUri, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> GetFromJsonAsync<TValue>(HttpClient client, Uri requestUri, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a GET request to the specified Uri and returns the value that results from deserializing the response body as JSON in an asynchronous operation.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<TValue> GetFromJsonAsync<TValue>(HttpClient client, Uri requestUri, CancellationToken cancellationToken = default);

  /// <summary>Sends a PATCH request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PatchAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Sends a PATCH request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the behavior during serialization.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PatchAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a PATCH request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PatchAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, CancellationToken cancellationToken);

  /// <summary>Sends a PATCH request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PatchAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Sends a PATCH request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the behavior during serialization.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PatchAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a PATCH request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.ArgumentNullException">The `client` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PatchAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, CancellationToken cancellationToken);

  /// <summary>Sends a POST request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PostAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Sends a POST request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the serialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PostAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a POST request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PostAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, CancellationToken cancellationToken);

  /// <summary>Sends a POST request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PostAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Sends a POST request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the serialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PostAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Sends a POST request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PostAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, CancellationToken cancellationToken);

  /// <summary>Send a PUT request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PutAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Send a PUT request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the serialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PutAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Send a PUT request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PutAsJsonAsync<TValue>(HttpClient client, string requestUri, TValue value, CancellationToken cancellationToken);

  /// <summary>Send a PUT request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="options">Options to control the behavior during serialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PutAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, JsonSerializerOptions options = default, CancellationToken cancellationToken = default);

  /// <summary>Send a PUT request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the serialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PutAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Send a PUT request to the specified Uri containing the `value` serialized as JSON in the request body.</summary>
  /// <param name="client">The client used to send the request.</param>
  /// <param name="requestUri">The Uri the request is sent to.</param>
  /// <param name="value">The value to serialize.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<HttpResponseMessage> PutAsJsonAsync<TValue>(HttpClient client, Uri requestUri, TValue value, CancellationToken cancellationToken);
}
