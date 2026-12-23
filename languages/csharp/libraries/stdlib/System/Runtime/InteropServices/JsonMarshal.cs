using System.Runtime.InteropServices;

/// <summary>An unsafe class that provides a set of methods to access the underlying data representations of JSON types.</summary>
public class JsonMarshal {

  /// <summary>Gets a `System.ReadOnlySpan` view over the raw JSON data of the given `System.Text.Json.JsonProperty` name.</summary>
  /// <param name="property">The JSON property from which to extract the span.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The span containing the raw JSON data of the `property` name. This will not include the enclosing quotes.</returns>
  public static ReadOnlySpan<byte> GetRawUtf8PropertyName(JsonProperty property);

  /// <summary>Gets a `System.ReadOnlySpan` view over the raw JSON data of the given `System.Text.Json.JsonElement`.</summary>
  /// <param name="element">The JSON element from which to extract the span.</param>
  /// <exception cref="T:System.ObjectDisposedException">The underlying `System.Text.Json.JsonDocument` has been disposed.</exception>
  /// <returns>The span containing the raw JSON data of`element`.</returns>
  public static ReadOnlySpan<byte> GetRawUtf8Value(JsonElement element);
}
