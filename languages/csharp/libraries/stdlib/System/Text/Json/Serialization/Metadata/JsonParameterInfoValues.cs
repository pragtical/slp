using System.Text.Json.Serialization.Metadata;

/// <summary>Provides information about a constructor parameter required for JSON deserialization.</summary>
public class JsonParameterInfoValues {

  /// <summary>Gets or sets the default value of the parameter.</summary>
  public object DefaultValue { get; set; }

  /// <summary>Gets or sets a value that specifies whether a default value was specified for the parameter.</summary>
  public bool HasDefaultValue { get; set; }

  /// <summary>Whether the parameter represents a required or init-only member initializer.</summary>
  public bool IsMemberInitializer { get; set; }

  /// <summary>Whether the parameter allows `null` values.</summary>
  public bool IsNullable { get; set; }

  /// <summary>Gets or sets the name of the parameter.</summary>
  public string Name { get; set; }

  /// <summary>Gets or sets the type of the parameter.</summary>
  public Type ParameterType { get; set; }

  /// <summary>Gets or sets the zero-based position of the parameter in the formal parameter list.</summary>
  public int Position { get; set; }

  /// <summary>Call `new JsonParameterInfoValues()`.</summary>
  public JsonParameterInfoValues();
}
