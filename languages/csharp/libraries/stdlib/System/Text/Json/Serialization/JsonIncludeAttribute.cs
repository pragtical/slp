using System.Text.Json.Serialization;

/// <summary>Indicates that the member should be included for serialization and deserialization.</summary>
/// <exception cref="T:System.InvalidOperationException">.NET 7 and earlier versions only: The attribute is applied to a non-public property.</exception>
public class JsonIncludeAttribute : JsonAttribute {

  /// <summary>Initializes a new instance of `System.Text.Json.Serialization.JsonIncludeAttribute`.</summary>
  public JsonIncludeAttribute();
}
