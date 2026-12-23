using System.Runtime.Versioning;

/// <summary>Provides methods to aid developers in writing version-safe code. This class cannot be inherited.</summary>
public class VersioningHelper {

  /// <summary>Returns a version-safe name based on the specified resource name and the intended resource consumption source.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="from">The scope of the resource.</param>
  /// <param name="to">The desired resource consumption scope.</param>
  /// <returns>A version-safe name.</returns>
  public static string MakeVersionSafeName(string name, ResourceScope from, ResourceScope to);

  /// <summary>Returns a version-safe name based on the specified resource name, the intended resource consumption scope, and the type using the resource.</summary>
  /// <param name="name">The name of the resource.</param>
  /// <param name="from">The beginning of the scope range.</param>
  /// <param name="to">The end of the scope range.</param>
  /// <param name="type">The `System.Type` of the resource.</param>
  /// <exception cref="T:System.ArgumentException">The values for `from` and `to` are invalid. The resource type in the `System.Runtime.Versioning.ResourceScope` enumeration is going from a more restrictive resource type to a more general resource type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>A version-safe name.</returns>
  public static string MakeVersionSafeName(string name, ResourceScope from, ResourceScope to, Type type);
}
