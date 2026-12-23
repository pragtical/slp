using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the metadata class to associate with a data model class.</summary>
public class MetadataTypeAttribute : Attribute {

  /// <summary>Gets the metadata class that is associated with a data-model partial class.</summary>
  /// <returns>The type value that represents the metadata class.</returns>
  public Type MetadataClassType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.MetadataTypeAttribute` class.</summary>
  /// <param name="metadataClassType">The metadata class to reference.</param>
  /// <exception cref="T:System.ArgumentNullException">`metadataClassType` is `null`.</exception>
  public MetadataTypeAttribute(Type metadataClassType);
}
