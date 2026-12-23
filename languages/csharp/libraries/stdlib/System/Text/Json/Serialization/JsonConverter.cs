using System.Text.Json.Serialization;

/// <summary>Converts an object or value to or from JSON.</summary>
public class JsonConverter {

  /// <summary>Gets the type being converted by the current converter instance.</summary>
  public Type Type { get; }

  /// <summary>When overridden in a derived class, determines whether the converter instance can convert the specified object type.</summary>
  /// <param name="typeToConvert">The type of the object to check whether it can be converted by this converter instance.</param>
  /// <returns>`true` if the instance can convert the specified object type; otherwise, `false`.</returns>
  public bool CanConvert(Type typeToConvert);
}
