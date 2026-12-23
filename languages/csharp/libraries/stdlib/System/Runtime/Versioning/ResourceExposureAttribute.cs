using System.Runtime.Versioning;

/// <summary>Specifies the resource exposure for a member of a class. This class cannot be inherited.</summary>
public class ResourceExposureAttribute : Attribute {

  /// <summary>Gets the resource exposure scope.</summary>
  /// <returns>A `System.Runtime.Versioning.ResourceScope` object.</returns>
  public ResourceScope ResourceExposureLevel { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Versioning.ResourceExposureAttribute` class with the specified exposure level.</summary>
  /// <param name="exposureLevel">The scope of the resource.</param>
  public ResourceExposureAttribute(ResourceScope exposureLevel);
}
