using System.Runtime.Versioning;

/// <summary>Indicates that an API is in preview. This attribute allows call sites to be flagged with a diagnostic that indicates that a preview feature is used. Authors can use this attribute to ship preview features in their assemblies.</summary>
public class RequiresPreviewFeaturesAttribute : Attribute {

  /// <summary>Gets the optional message associated with this attribute instance.</summary>
  public string Message { get; }

  /// <summary>Gets or sets the optional URL associated with this attribute instance.</summary>
  public string Url { get; set; }

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.RequiresPreviewFeaturesAttribute` class.</summary>
  public RequiresPreviewFeaturesAttribute();

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.RequiresPreviewFeaturesAttribute` class with the specified message.</summary>
  /// <param name="message">An optional message associated with this attribute instance.</param>
  public RequiresPreviewFeaturesAttribute(string message);
}
