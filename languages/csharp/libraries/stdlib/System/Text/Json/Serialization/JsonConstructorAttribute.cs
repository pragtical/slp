using System.Text.Json.Serialization;

/// <summary>When placed on a constructor, indicates that the constructor should be used to create instances of the type on deserialization.</summary>
public class JsonConstructorAttribute : JsonAttribute {

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonConstructorAttribute`.</summary>
  public JsonConstructorAttribute();
}
