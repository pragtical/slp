using System.Net.Http.Json;

/// <summary>Provides HTTP content based on JSON.</summary>
public class JsonContent : HttpContent {

  /// <summary>Gets the type of the `System.Net.Http.Json.JsonContent.Value` to be serialized by this instance.</summary>
  /// <returns>The type of the `System.Net.Http.Json.JsonContent.Value` to be serialized by this instance.</returns>
  public Type ObjectType { get; }

  /// <summary>Gets the value to be serialized and used as the body of the `System.Net.Http.HttpRequestMessage` that sends this instance.</summary>
  /// <returns>The value to be serialized and used as the body of the `System.Net.Http.HttpRequestMessage` that sends this instance.</returns>
  public object Value { get; }

  /// <summary>Creates a new instance of the `System.Net.Http.Json.JsonContent` class that will contain the `inputValue` serialized as JSON.</summary>
  /// <param name="inputValue">The value to serialize.</param>
  /// <param name="inputType">The type of the value to serialize.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  /// <param name="options">Options to control the behavior during serialization, the default options are `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <returns>A `System.Net.Http.Json.JsonContent` instance.</returns>
  public static JsonContent Create(object inputValue, Type inputType, MediaTypeHeaderValue mediaType = default, JsonSerializerOptions options = default);

  /// <summary>Creates a new instance of the `System.Net.Http.Json.JsonContent` class that will contain the `inputValue` serialized as JSON.</summary>
  /// <param name="inputValue">The value to serialize.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  /// <param name="options">Options to control the behavior during serialization, the default options are `System.Text.Json.JsonSerializerDefaults.Web`.</param>
  /// <returns>A `System.Net.Http.Json.JsonContent` instance.</returns>
  public static JsonContent Create<T>(T inputValue, MediaTypeHeaderValue mediaType = default, JsonSerializerOptions options = default);

  /// <summary>Creates a new instance of the `System.Net.Http.Json.JsonContent` class that will contain the `inputValue` serialized as JSON.</summary>
  /// <param name="inputValue">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the serialization behavior.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  /// <returns>A `System.Net.Http.Json.JsonContent` instance.</returns>
  public static JsonContent Create<T>(T inputValue, JsonTypeInfo<T> jsonTypeInfo, MediaTypeHeaderValue mediaType = default);

  /// <summary>Creates a new instance of the `System.Net.Http.Json.JsonContent` class that will contain the `inputValue` serialized as JSON.</summary>
  /// <param name="inputValue">The value to serialize.</param>
  /// <param name="jsonTypeInfo">The JsonTypeInfo used to control the serialization behavior.</param>
  /// <param name="mediaType">The media type to use for the content.</param>
  /// <returns>A `System.Net.Http.Json.JsonContent` instance.</returns>
  public static JsonContent Create(object inputValue, JsonTypeInfo jsonTypeInfo, MediaTypeHeaderValue mediaType = default);
}
