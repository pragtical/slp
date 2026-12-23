using System.Text.Json.Nodes;

/// <summary>Represents a mutable JSON value.</summary>
public class JsonValue : JsonNode {

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(bool value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(byte value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(char value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(DateTime value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(DateTimeOffset value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(decimal value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(double value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Guid value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(short value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(int value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(long value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<bool> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<byte> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<char> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<DateTimeOffset> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<DateTime> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<decimal> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<double> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<Guid> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<short> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<int> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<long> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<sbyte> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<float> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<JsonElement> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<ushort> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<uint> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(Nullable<ulong> value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(sbyte value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(float value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(string value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(JsonElement value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(ushort value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(uint value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The underlying value of the new `System.Text.Json.Nodes.JsonValue` instance.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create(ulong value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The value to create.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create<T>(T value, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</summary>
  /// <param name="value">The value to create.</param>
  /// <param name="jsonTypeInfo">The `System.Text.Json.Serialization.Metadata.JsonTypeInfo` that will be used to serialize the value.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonValue` class that contains the specified value.</returns>
  public static JsonValue Create<T>(T value, JsonTypeInfo<T> jsonTypeInfo, Nullable<JsonNodeOptions> options = default);

  /// <summary>Tries to obtain the current JSON value and returns a value that indicates whether the operation succeeded.</summary>
  /// <param name="value">When this method returns, contains the parsed value.</param>
  /// <returns>`true` if the value can be successfully obtained; otherwise, `false`.</returns>
  public bool TryGetValue<T>(out T value);
}
