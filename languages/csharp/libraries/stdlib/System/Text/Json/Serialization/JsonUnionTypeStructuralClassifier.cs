using System.Text.Json.Serialization;

/// <summary>Use `JsonUnionTypeStructuralClassifier` from `System.Text.Json.Serialization.JsonUnionTypeStructuralClassifier`.</summary>
public class JsonUnionTypeStructuralClassifier : JsonTypeClassifierFactory {

  /// <summary>Call `new JsonUnionTypeStructuralClassifier()`.</summary>
  public JsonUnionTypeStructuralClassifier();

  /// <summary>Call `CanClassify(context)` to obtain a `bool` value.</summary>
  public bool CanClassify(JsonTypeClassifierContext context);

  /// <summary>Call `CreateJsonClassifier(context, options)` to obtain a `JsonTypeClassifier` value.</summary>
  public JsonTypeClassifier CreateJsonClassifier(JsonTypeClassifierContext context, JsonSerializerOptions options);
}
