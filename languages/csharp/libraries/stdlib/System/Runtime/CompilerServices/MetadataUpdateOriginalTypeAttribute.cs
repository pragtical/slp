using System.Runtime.CompilerServices;

/// <summary>Emitted by the compiler when a type that's marked with `System.Runtime.CompilerServices.CreateNewOnMetadataUpdateAttribute` is updated during a hot reload session.</summary>
public class MetadataUpdateOriginalTypeAttribute : Attribute {

  /// <summary>Gets the original version of the type that this attribtue is attached to.</summary>
  public Type OriginalType { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.MetadataUpdateOriginalTypeAttribute` class.</summary>
  /// <param name="originalType">The original type that was updated.</param>
  public MetadataUpdateOriginalTypeAttribute(Type originalType);
}
