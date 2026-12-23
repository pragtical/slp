using System.Text.Json.Serialization;

/// <summary>Use `JsonTypeClassifierFactory` from `System.Text.Json.Serialization.JsonTypeClassifierFactory`.</summary>
public class JsonTypeClassifierFactory {

  /// <summary>Call `CanClassify(context)` to obtain a `bool` value.</summary>
  public bool CanClassify(JsonTypeClassifierContext context);

  /// <summary>Call `CreateJsonClassifier(context, options)` to obtain a `JsonTypeClassifier` value.</summary>
  public JsonTypeClassifier CreateJsonClassifier(JsonTypeClassifierContext context, JsonSerializerOptions options);
}
