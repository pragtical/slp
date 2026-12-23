using System.Text.Json.Nodes;

/// <summary>Options to control `System.Text.Json.Nodes.JsonNode` behavior.</summary>
public struct JsonNodeOptions {

  /// <summary>Gets or sets a value that indicates whether property names on `System.Text.Json.Nodes.JsonObject` are case insensitive.</summary>
  /// <returns>`true` if property names are case insensitive; `false` if property names are case sensitive.</returns>
  public bool PropertyNameCaseInsensitive { get; set; }
}
