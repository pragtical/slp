using System.Text.Json.Serialization;

/// <summary>Use `JsonTypeClassifierFactory` from `System.Text.Json.Serialization.JsonTypeClassifierFactory`1`.</summary>
public class JsonTypeClassifierFactory<T> : JsonTypeClassifierFactory {

  /// <summary>Call `CanClassify(context)` to obtain a `bool` value.</summary>
  public bool CanClassify(JsonTypeClassifierContext context);
}
