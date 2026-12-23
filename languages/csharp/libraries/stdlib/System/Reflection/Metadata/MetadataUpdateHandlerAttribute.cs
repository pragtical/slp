using System.Reflection.Metadata;

/// <summary>Indicates that a type that should receive notifications of metadata updates.</summary>
public class MetadataUpdateHandlerAttribute : Attribute {

  /// <summary>Gets the type that handles metadata updates and that should be notified when any occur.</summary>
  public Type HandlerType { get; }

  /// <summary>Initializes the attribute.</summary>
  /// <param name="handlerType">A type that handles metadata updates and that should be notified when any occur.</param>
  public MetadataUpdateHandlerAttribute(Type handlerType);
}
