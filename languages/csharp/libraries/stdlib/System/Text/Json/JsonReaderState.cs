using System.Text.Json;

/// <summary>Defines an opaque type that holds and saves all the relevant state information, which must be provided to the `System.Text.Json.Utf8JsonReader` to continue reading after processing incomplete data.</summary>
public struct JsonReaderState {

  /// <summary>Gets the custom behavior to use when reading JSON data using the `System.Text.Json.Utf8JsonReader` struct that may deviate from strict adherence to the JSON specification, which is the default behavior.</summary>
  /// <returns>The custom behavior to use when reading JSON data.</returns>
  public JsonReaderOptions Options { get; }

  /// <summary>Constructs a new `System.Text.Json.JsonReaderState` instance.</summary>
  /// <param name="options">Defines the customized behavior of the `System.Text.Json.Utf8JsonReader` that is different from the JSON RFC (for example how to handle comments, or the maximum depth allowed when reading). By default, the `System.Text.Json.Utf8JsonReader` follows the JSON RFC strictly (comments within the JSON are invalid) and reads up to a maximum depth of 64.</param>
  /// <exception cref="T:System.ArgumentException">The maximum depth is set to a non-positive value (&lt; 0).</exception>
  public JsonReaderState(JsonReaderOptions options = default);
}
