using System.Text.Json.Serialization;

/// <summary>Use `JsonUnionAttribute` from `System.Text.Json.Serialization.JsonUnionAttribute`.</summary>
public class JsonUnionAttribute : JsonAttribute {

  /// <summary>Access the `Type` property `JsonUnionAttribute.TypeClassifier`.</summary>
  public Type TypeClassifier { get; set; }

  /// <summary>Call `new JsonUnionAttribute()`.</summary>
  public JsonUnionAttribute();
}
