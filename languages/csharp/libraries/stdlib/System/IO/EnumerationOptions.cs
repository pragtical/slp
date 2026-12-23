using System.IO;

/// <summary>Provides file and directory enumeration options.</summary>
public class EnumerationOptions {

  /// <summary>Gets or sets the attributes to skip.</summary>
  /// <returns>The attributes to skip. The default is `FileAttributes.Hidden | FileAttributes.System`.</returns>
  public FileAttributes AttributesToSkip { get; set; }

  /// <summary>Gets or sets the suggested buffer size, in bytes.</summary>
  /// <returns>The buffer size. The default is 0 (no suggestion).</returns>
  public int BufferSize { get; set; }

  /// <summary>Gets or sets a value that indicates whether to skip files or directories when access is denied (for example, `System.UnauthorizedAccessException` or `System.Security.SecurityException`).</summary>
  /// <returns>`true` to skip innacessible files or directories; otherwise, `false`. The default is `true`.</returns>
  public bool IgnoreInaccessible { get; set; }

  /// <summary>Gets or sets the case-matching behavior.</summary>
  /// <returns>One of the enumeration values that indicates the case-matching behavior. The default is `System.IO.MatchCasing.PlatformDefault`.</returns>
  public MatchCasing MatchCasing { get; set; }

  /// <summary>Gets or sets the match type.</summary>
  /// <returns>One of the enumeration values that indicates the match type. The default is `System.IO.MatchType.Simple`.</returns>
  public MatchType MatchType { get; set; }

  /// <summary>Gets or sets a value that indicates the maximum directory depth to recurse while enumerating, when `System.IO.EnumerationOptions.RecurseSubdirectories` is set to `true`.</summary>
  /// <returns>A number that represents the maximum directory depth to recurse while enumerating. The default is `System.Int32.MaxValue`.</returns>
  public int MaxRecursionDepth { get; set; }

  /// <summary>Gets or sets a value that indicates whether to recurse into subdirectories while enumerating.</summary>
  /// <returns>`true` to recurse into subdirectories; otherwise, `false`. The default is `false`.</returns>
  public bool RecurseSubdirectories { get; set; }

  /// <summary>Gets or sets a value that indicates whether to return the special directory entries "." and "..".</summary>
  /// <returns>`true` to return the special directory entries "." and ".."; otherwise, `false`.</returns>
  public bool ReturnSpecialDirectories { get; set; }

  /// <summary>Initializes a new instance of the `System.IO.EnumerationOptions` class with the recommended default options.</summary>
  public EnumerationOptions();
}
