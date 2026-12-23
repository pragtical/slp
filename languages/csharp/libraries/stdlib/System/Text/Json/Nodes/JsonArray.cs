using System.Text.Json.Nodes;

/// <summary>Represents a mutable JSON array.</summary>
public class JsonArray : JsonNode {

  /// <summary>Gets the number of elements contained in the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonArray` class that is empty.</summary>
  /// <param name="options">Options to control the behavior.</param>
  public JsonArray(Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonArray` class that contains items from the specified params span.</summary>
  /// <param name="options">Options to control the behavior.</param>
  /// <param name="items">The items to add to the new `System.Text.Json.Nodes.JsonArray`.</param>
  public JsonArray(JsonNodeOptions options, ReadOnlySpan<JsonNode> items);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonArray` class that contains items from the specified params array.</summary>
  /// <param name="options">Options to control the behavior.</param>
  /// <param name="items">The items to add to the new `System.Text.Json.Nodes.JsonArray`.</param>
  public JsonArray(JsonNodeOptions options, params JsonNode[] items);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonArray` class that contains items from the specified span.</summary>
  /// <param name="items">The items to add to the new `System.Text.Json.Nodes.JsonArray`.</param>
  public JsonArray(ReadOnlySpan<JsonNode> items);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonArray` class that contains items from the specified array.</summary>
  /// <param name="items">The items to add to the new `System.Text.Json.Nodes.JsonArray`.</param>
  public JsonArray(params JsonNode[] items);

  /// <summary>Adds a `System.Text.Json.Nodes.JsonNode` to the end of the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="item">The `System.Text.Json.Nodes.JsonNode` to be added to the end of the `System.Text.Json.Nodes.JsonArray`.</param>
  public void Add(JsonNode item);

  /// <summary>Adds an object to the end of the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="value">The object to be added to the end of the `System.Text.Json.Nodes.JsonArray`.</param>
  public void Add<T>(T value);

  /// <summary>Removes all elements from the `System.Text.Json.Nodes.JsonArray`.</summary>
  public void Clear();

  /// <summary>Determines whether an element is in the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="item">The object to locate in the `System.Text.Json.Nodes.JsonArray`.</param>
  /// <returns>`true` if `item` is found in the `System.Text.Json.Nodes.JsonArray`; otherwise, `false`.</returns>
  public bool Contains(JsonNode item);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonArray` class that contains items from the specified `System.Text.Json.JsonElement`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement`.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <exception cref="T:System.InvalidOperationException">The `element` is not a `System.Text.Json.JsonValueKind.Array`.</exception>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonArray` class that contains items from the specified `System.Text.Json.JsonElement`.</returns>
  public static JsonArray Create(JsonElement element, Nullable<JsonNodeOptions> options = default);

  /// <summary>Returns an enumerator that iterates through the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <returns>An `System.Collections.Generic.IEnumerator` for the `System.Text.Json.Nodes.JsonArray`.</returns>
  public IEnumerator<JsonNode> GetEnumerator();

  /// <summary>Returns an enumerable that wraps calls to `System.Text.Json.Nodes.JsonNode.GetValue`.</summary>
  /// <returns>An enumerable iterating over values of the array.</returns>
  public IEnumerable<T> GetValues<T>();

  /// <summary>The object to locate in the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="item">The `System.Text.Json.Nodes.JsonNode` to locate in the `System.Text.Json.Nodes.JsonArray`.</param>
  /// <returns>The index of item if found in the list; otherwise, -1.</returns>
  public int IndexOf(JsonNode item);

  /// <summary>Inserts an element into the `System.Text.Json.Nodes.JsonArray` at the specified index.</summary>
  /// <param name="index">The zero-based index at which `item` should be inserted.</param>
  /// <param name="item">The `System.Text.Json.Nodes.JsonNode` to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or `index` is greater than `System.Text.Json.Nodes.JsonArray.Count`.</exception>
  public void Insert(int index, JsonNode item);

  /// <summary>Removes the first occurrence of a specific `System.Text.Json.Nodes.JsonNode` from the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="item">The `System.Text.Json.Nodes.JsonNode` to remove from the `System.Text.Json.Nodes.JsonArray`.</param>
  /// <returns>`true` if `item` is successfully removed; otherwise, `false`.</returns>
  public bool Remove(JsonNode item);

  /// <summary>Removes the element at the specified index of the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="index">The zero-based index of the element to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or `index` is greater than `System.Text.Json.Nodes.JsonArray.Count`.</exception>
  public void RemoveAt(int index);

  /// <summary>Removes all the elements that match the conditions defined by the specified predicate.</summary>
  /// <param name="match">The predicate that defines the conditions of the elements to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The number of elements removed from the `System.Text.Json.Nodes.JsonArray`.</returns>
  public int RemoveAll(Func<JsonNode,bool> match);

  /// <summary>Removes a range of elements from the `System.Text.Json.Nodes.JsonArray`.</summary>
  /// <param name="index">The zero-based starting index of the range of elements to remove.</param>
  /// <param name="count">The number of elements to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` or `count` is less than 0.</exception>
  /// <exception cref="T:System.ArgumentException">`index` and `count` do not denote a valid range of elements in the `System.Text.Json.Nodes.JsonArray`.</exception>
  public void RemoveRange(int index, int count);

  /// <summary>Writes the `System.Text.Json.Nodes.JsonNode` into the provided `System.Text.Json.Utf8JsonWriter` as JSON.</summary>
  /// <param name="writer">The `System.Text.Json.Utf8JsonWriter`.</param>
  /// <param name="options">Options to control the serialization behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">The `writer` parameter is `null`.</exception>
  public void WriteTo(Utf8JsonWriter writer, JsonSerializerOptions options = default);
}
