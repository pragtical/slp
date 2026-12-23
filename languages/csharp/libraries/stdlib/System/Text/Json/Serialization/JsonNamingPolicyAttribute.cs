using System.Text.Json.Serialization;

/// <summary>Use `JsonNamingPolicyAttribute` from `System.Text.Json.Serialization.JsonNamingPolicyAttribute`.</summary>
public class JsonNamingPolicyAttribute : JsonAttribute {

  /// <summary>Access the `JsonNamingPolicy` property `JsonNamingPolicyAttribute.NamingPolicy`.</summary>
  public JsonNamingPolicy NamingPolicy { get; }

  /// <summary>Call `new JsonNamingPolicyAttribute(namingPolicy)`.</summary>
  public JsonNamingPolicyAttribute(JsonKnownNamingPolicy namingPolicy);
}
