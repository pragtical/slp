using System.Text.Json.Serialization;

/// <summary>When placed on a type, determines the `System.Text.Json.Serialization.JsonUnmappedMemberHandling` configuration for the specific type, overriding the global `System.Text.Json.JsonSerializerOptions.UnmappedMemberHandling` setting.</summary>
public class JsonUnmappedMemberHandlingAttribute : JsonAttribute {

  /// <summary>Gets the unmapped member handling setting for the attribute.</summary>
  public JsonUnmappedMemberHandling UnmappedMemberHandling { get; }

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonUnmappedMemberHandlingAttribute`.</summary>
  /// <param name="unmappedMemberHandling">The handling to apply to the current member.</param>
  public JsonUnmappedMemberHandlingAttribute(JsonUnmappedMemberHandling unmappedMemberHandling);
}
