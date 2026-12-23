using System.Text.Json.Serialization;

/// <summary>Use `JsonTypeClassifierContext` from `System.Text.Json.Serialization.JsonTypeClassifierContext`.</summary>
public class JsonTypeClassifierContext {

  /// <summary>Access the `Type` property `JsonTypeClassifierContext.DeclaringType`.</summary>
  public Type DeclaringType { get; }

  /// <summary>Access the `IReadOnlyList&lt;JsonDerivedType&gt;` property `JsonTypeClassifierContext.DerivedTypes`.</summary>
  public IReadOnlyList<JsonDerivedType> DerivedTypes { get; }

  /// <summary>Access the `JsonTypeClassifierKind` property `JsonTypeClassifierContext.Kind`.</summary>
  public JsonTypeClassifierKind Kind { get; }

  /// <summary>Access the `IReadOnlyList&lt;JsonUnionCaseInfo&gt;` property `JsonTypeClassifierContext.UnionCases`.</summary>
  public IReadOnlyList<JsonUnionCaseInfo> UnionCases { get; }

  /// <summary>Access the `string` property `JsonTypeClassifierContext.TypeDiscriminatorPropertyName`.</summary>
  public string TypeDiscriminatorPropertyName { get; }
}
