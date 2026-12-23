using Microsoft.Extensions.Configuration;

/// <summary>Provides utility methods and constants for manipulating Configuration paths.</summary>
public class ConfigurationPath {

  /// <summary>The delimiter ":" used to separate individual keys in a path.</summary>
  public static string KeyDelimiter;

  /// <summary>Combines path segments into one path.</summary>
  /// <param name="pathSegments">The path segments to combine.</param>
  /// <returns>The combined path.</returns>
  public static string Combine(IEnumerable<string> pathSegments);

  /// <summary>Combines path segments into one path.</summary>
  /// <param name="pathSegments">The path segments to combine.</param>
  /// <returns>The combined path.</returns>
  public static string Combine(params string[] pathSegments);

  /// <summary>Extracts the path corresponding to the parent node for a given path.</summary>
  /// <param name="path">The path.</param>
  /// <returns>The original path minus the last individual segment found in it. Null if the original path corresponds to a top level node.</returns>
  public static string GetParentPath(string path);

  /// <summary>Extracts the last path segment from the path.</summary>
  /// <param name="path">The path.</param>
  /// <returns>The last path segment of the path.</returns>
  public static string GetSectionKey(string path);
}
