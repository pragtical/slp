using System.Text.Json.Nodes;

/// <summary>Represents a mutable JSON object.</summary>
public class JsonObject : JsonNode {

  /// <summary>Gets the number of elements contained in `System.Text.Json.Nodes.JsonObject`.</summary>
  /// <returns>The number of elements contained in the `System.Collections.Generic.ICollection`.</returns>
  public int Count { get; }

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonObject` class that contains the specified `properties`.</summary>
  /// <param name="properties">The properties to be added.</param>
  /// <param name="options">Options to control the behavior.</param>
  public JsonObject(IEnumerable<KeyValuePair<string,JsonNode>> properties, Nullable<JsonNodeOptions> options = default);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonObject` class that is empty.</summary>
  /// <param name="options">Options to control the behavior.</param>
  public JsonObject(Nullable<JsonNodeOptions> options = default);

  /// <summary>Adds the specified property to the `System.Text.Json.Nodes.JsonObject`.</summary>
  /// <param name="property">The KeyValuePair structure representing the property name and value to add to the `System.Text.Json.Nodes.JsonObject`.</param>
  /// <exception cref="T:System.ArgumentException">An element with the same property name already exists in the `System.Text.Json.Nodes.JsonObject`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The property name of `property` is `null`.</exception>
  public void Add(KeyValuePair<string,JsonNode> property);

  /// <summary>Adds an element with the provided property name and value to the `System.Text.Json.Nodes.JsonObject`.</summary>
  /// <param name="propertyName">The property name of the element to add.</param>
  /// <param name="value">The value of the element to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName`is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same property name already exists in the `System.Text.Json.Nodes.JsonObject`.</exception>
  public void Add(string propertyName, JsonNode value);

  /// <summary>Adds an element with the provided name and value to the `System.Text.Json.Nodes.JsonObject`, if a property named `propertyName` doesn't already exist.</summary>
  /// <param name="propertyName">The property name of the element to add.</param>
  /// <param name="value">The value of the element to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>`true` if the property didn't exist and the element was added; otherwise, `false`.</returns>
  public bool TryAdd(string propertyName, JsonNode value);

  /// <summary>Adds an element with the provided name and value to the `System.Text.Json.Nodes.JsonObject`, if a property named `propertyName` doesn't already exist.</summary>
  /// <param name="propertyName">The property name of the element to add.</param>
  /// <param name="value">The value of the element to add.</param>
  /// <param name="index">The index of the added or existing `propertyName`. This is always a valid index into the `System.Text.Json.Nodes.JsonObject`.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>`true` if the property didn't exist and the element was added; otherwise, `false`.</returns>
  public bool TryAdd(string propertyName, JsonNode value, out int index);

  /// <summary>Removes all elements from the `System.Text.Json.Nodes.JsonObject`.</summary>
  public void Clear();

  /// <summary>Determines whether the `System.Text.Json.Nodes.JsonObject` contains an element with the specified property name.</summary>
  /// <param name="propertyName">The property name to locate in the `System.Text.Json.Nodes.JsonObject`.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>`true` if the `System.Text.Json.Nodes.JsonObject` contains an element with the specified property name; otherwise, `false`.</returns>
  public bool ContainsKey(string propertyName);

  /// <summary>Initializes a new instance of the `System.Text.Json.Nodes.JsonObject` class that contains properties from the specified `System.Text.Json.JsonElement`.</summary>
  /// <param name="element">The `System.Text.Json.JsonElement`.</param>
  /// <param name="options">Options to control the behavior.</param>
  /// <returns>The new instance of the `System.Text.Json.Nodes.JsonObject` class that contains properties from the specified `System.Text.Json.JsonElement`.</returns>
  public static JsonObject Create(JsonElement element, Nullable<JsonNodeOptions> options = default);

  /// <summary>Gets the property of the specified index.</summary>
  /// <param name="index">The zero-based index of the pair to get.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Text.Json.Nodes.JsonObject.Count`.</exception>
  /// <returns>The property at the specified index as a key/value pair.</returns>
  public KeyValuePair<string,JsonNode> GetAt(int index);

  /// <summary>Returns an enumerator that iterates through the `System.Text.Json.Nodes.JsonObject`.</summary>
  /// <returns>An enumerator that iterates through the `System.Text.Json.Nodes.JsonObject`.</returns>
  public IEnumerator<KeyValuePair<string,JsonNode>> GetEnumerator();

  /// <summary>Determines the index of a specific property name in the object.</summary>
  /// <param name="propertyName">The property name to locate.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>The index of `propertyName` if found; otherwise, -1.</returns>
  public int IndexOf(string propertyName);

  /// <summary>Inserts a property into the object at the specified index.</summary>
  /// <param name="index">The zero-based index at which the property should be inserted.</param>
  /// <param name="propertyName">The property name to insert.</param>
  /// <param name="value">The JSON value to insert.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Text.Json.Nodes.JsonObject`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than `System.Text.Json.Nodes.JsonObject.Count`.</exception>
  public void Insert(int index, string propertyName, JsonNode value);

  /// <summary>Removes the element with the specified property name from the `System.Text.Json.Nodes.JsonObject`.</summary>
  /// <param name="propertyName">The property name of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>`true` if the element is successfully removed; otherwise, `false`.</returns>
  public bool Remove(string propertyName);

  /// <summary>Removes the property at the specified index.</summary>
  /// <param name="index">The zero-based index of the item to remove.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Text.Json.Nodes.JsonObject.Count`.</exception>
  public void RemoveAt(int index);

  /// <summary>Sets a new property at the specified index.</summary>
  /// <param name="index">The zero-based index of the property to set.</param>
  /// <param name="propertyName">The property name to store at the specified index.</param>
  /// <param name="value">The JSON value to store at the specified index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Text.Json.Nodes.JsonObject.Count`.</exception>
  /// <exception cref="T:System.ArgumentException">`propertyName` is already specified in a different index.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` already has a parent.</exception>
  public void SetAt(int index, string propertyName, JsonNode value);

  /// <summary>Sets a new property value at the specified index.</summary>
  /// <param name="index">The zero-based index of the property to set.</param>
  /// <param name="value">The JSON value to store at the specified index.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than 0 or greater than or equal to `System.Text.Json.Nodes.JsonObject.Count`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`value` already has a parent.</exception>
  public void SetAt(int index, JsonNode value);

  /// <summary>Returns the value of a property with the specified name.</summary>
  /// <param name="propertyName">The name of the property to return.</param>
  /// <param name="jsonNode">The JSON value of the property with the specified name.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>`true` if a property with the specified name was found; otherwise, `false`.</returns>
  public bool TryGetPropertyValue(string propertyName, out JsonNode jsonNode);

  /// <summary>Gets the value associated with the specified property name.</summary>
  /// <param name="propertyName">The property name of the value to get.</param>
  /// <param name="jsonNode">When this method returns, it contains the value associated with the specified property name, if the property name is found; otherwise `null`.</param>
  /// <param name="index">The index of `propertyName` if found; otherwise, -1.</param>
  /// <exception cref="T:System.ArgumentNullException">`propertyName` is `null`.</exception>
  /// <returns>`true` if the `System.Text.Json.Nodes.JsonObject` contains an element with the specified property name; otherwise, `false`.</returns>
  public bool TryGetPropertyValue(string propertyName, out JsonNode jsonNode, out int index);

  /// <summary>Writes the `System.Text.Json.Nodes.JsonNode` into the provided `System.Text.Json.Utf8JsonWriter` as JSON.</summary>
  /// <param name="writer">The `System.Text.Json.Utf8JsonWriter`.</param>
  /// <param name="options">Options to control the serialization behavior.</param>
  /// <exception cref="T:System.ArgumentNullException">The `writer` parameter is `null`.</exception>
  public void WriteTo(Utf8JsonWriter writer, JsonSerializerOptions options = default);
}
