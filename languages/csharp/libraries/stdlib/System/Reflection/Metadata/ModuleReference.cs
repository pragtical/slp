using System.Reflection.Metadata;

/// <summary>Use `ModuleReference` from `System.Reflection.Metadata.ModuleReference`.</summary>
public struct ModuleReference {

  /// <summary>Access the `StringHandle` property `ModuleReference.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();
}
