using System.Text.Json.Serialization;

/// <summary>Determines the string value that should be used when serializing an enum member.</summary>
public class JsonStringEnumMemberNameAttribute : Attribute {

  /// <summary>Gets the name of the enum member.</summary>
  public string Name { get; }

  /// <summary>Creates new attribute instance with a specified enum member name.</summary>
  /// <param name="name">The name to apply to the current enum member.</param>
  public JsonStringEnumMemberNameAttribute(string name);
}
