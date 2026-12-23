using System.Text.Json.Serialization.Metadata;

/// <summary>Use `JsonUnionInfoValues` from `System.Text.Json.Serialization.Metadata.JsonUnionInfoValues`1`.</summary>
public class JsonUnionInfoValues<T> {

  /// <summary>Access the `JsonTypeClassifier` property `JsonUnionInfoValues.TypeClassifier`.</summary>
  public JsonTypeClassifier TypeClassifier { get; set; }

  /// <summary>Access the `JsonTypeClassifierFactory` property `JsonUnionInfoValues.TypeClassifierFactory`.</summary>
  public JsonTypeClassifierFactory TypeClassifierFactory { get; set; }

  /// <summary>Access the `IList&lt;JsonUnionCaseInfo&gt;` property `JsonUnionInfoValues.UnionCases`.</summary>
  public IList<JsonUnionCaseInfo> UnionCases { get; set; }

  /// <summary>Access the `Func&lt;Type,object,T&gt;` property `JsonUnionInfoValues.UnionConstructor`.</summary>
  public Func<Type,object,T> UnionConstructor { get; set; }

  /// <summary>Access the `Func&lt;T,ValueTuple&lt;Type,object&gt;&gt;` property `JsonUnionInfoValues.UnionDeconstructor`.</summary>
  public Func<T,ValueTuple<Type,object>> UnionDeconstructor { get; set; }

  /// <summary>Call `new JsonUnionInfoValues()`.</summary>
  public JsonUnionInfoValues();
}
