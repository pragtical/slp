using System.Text.Json.Serialization.Metadata;

/// <summary>Use `JsonUnionCaseInfo` from `System.Text.Json.Serialization.Metadata.JsonUnionCaseInfo`.</summary>
public class JsonUnionCaseInfo {

  /// <summary>Access the `bool` property `JsonUnionCaseInfo.IsNullable`.</summary>
  public bool IsNullable { get; set; }

  /// <summary>Access the `Type` property `JsonUnionCaseInfo.CaseType`.</summary>
  public Type CaseType { get; }

  /// <summary>Call `new JsonUnionCaseInfo(caseType)`.</summary>
  public JsonUnionCaseInfo(Type caseType);
}
