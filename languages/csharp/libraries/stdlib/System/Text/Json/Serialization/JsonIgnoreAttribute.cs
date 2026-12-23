using System.Text.Json.Serialization;

/// <summary>Prevents a property from being serialized or deserialized.</summary>
public class JsonIgnoreAttribute : JsonAttribute {

  /// <summary>Gets or sets the condition that must be met before a property will be ignored.</summary>
  public JsonIgnoreCondition Condition { get; set; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonIgnoreAttribute`.</summary>
  public JsonIgnoreAttribute();
}
