using System.Reflection.Metadata;

/// <summary>Use `EventDefinition` from `System.Reflection.Metadata.EventDefinition`.</summary>
public struct EventDefinition {

  /// <summary>Access the `EventAttributes` property `EventDefinition.Attributes`.</summary>
  public EventAttributes Attributes { get; }

  /// <summary>Access the `StringHandle` property `EventDefinition.Name`.</summary>
  public StringHandle Name { get; }

  /// <summary>Access the `EntityHandle` property `EventDefinition.Type`.</summary>
  public EntityHandle Type { get; }

  /// <summary>Call `GetAccessors()` to obtain a `EventAccessors` value.</summary>
  public EventAccessors GetAccessors();

  /// <summary>Call `GetCustomAttributes()` to obtain a `CustomAttributeHandleCollection` value.</summary>
  public CustomAttributeHandleCollection GetCustomAttributes();

  /// <summary>Returns a handle to the type that declares this event.</summary>
  public TypeDefinitionHandle GetDeclaringType();
}
