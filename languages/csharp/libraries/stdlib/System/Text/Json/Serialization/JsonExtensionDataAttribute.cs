using System.Text.Json.Serialization;

/// <summary>When placed on a property of type `System.Collections.Generic.IDictionary`, any properties that do not have a matching member are added to that dictionary during deserialization and written during serialization.</summary>
public class JsonExtensionDataAttribute : JsonAttribute {

  /// <summary>Initializes a new instance of the `System.Text.Json.Serialization.JsonExtensionDataAttribute` class.</summary>
  public JsonExtensionDataAttribute();
}
