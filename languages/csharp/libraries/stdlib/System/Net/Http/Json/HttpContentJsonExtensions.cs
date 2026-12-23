using System.Net.Http.Json;

/// <summary>Contains extension methods to read and then parse the `System.Net.Http.HttpContent` from JSON.</summary>
public class HttpContentJsonExtensions {

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an async enumerable operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> ReadFromJsonAsAsyncEnumerable<TValue>(HttpContent content, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an async enumerable operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the deserialization behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">The `content` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> ReadFromJsonAsAsyncEnumerable<TValue>(HttpContent content, JsonTypeInfo<TValue> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an async enumerable operation.</summary>
  /// <exception cref="T:System.ArgumentNullException">The `content` is `null`.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>An `System.Collections.Generic.IAsyncEnumerable` that represents the deserialized response body.</returns>
  public static IAsyncEnumerable<TValue> ReadFromJsonAsAsyncEnumerable<TValue>(HttpContent content, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an asynchronous operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> ReadFromJsonAsync(HttpContent content, Type type, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an asynchronous operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="context">The JsonSerializerContext used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> ReadFromJsonAsync(HttpContent content, Type type, JsonSerializerContext context, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an asynchronous operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="type">The type of the object to deserialize to and return.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<object> ReadFromJsonAsync(HttpContent content, Type type, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an asynchronous operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="options">Options to control the behavior during deserialization. The default options are those specified by `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<T> ReadFromJsonAsync<T>(HttpContent content, JsonSerializerOptions options, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an asynchronous operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the deserialization behavior.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<T> ReadFromJsonAsync<T>(HttpContent content, JsonTypeInfo<T> jsonTypeInfo, CancellationToken cancellationToken = default);

  /// <summary>Reads the HTTP content and returns the value that results from deserializing the content as JSON in an asynchronous operation.</summary>
  /// <param name="content">The content to read from.</param>
  /// <param name="cancellationToken">A cancellation token that can be used by other objects or threads to receive notice of cancellation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>The task object representing the asynchronous operation.</returns>
  public static Task<T> ReadFromJsonAsync<T>(HttpContent content, CancellationToken cancellationToken = default);
}
