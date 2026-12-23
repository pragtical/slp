using System.Diagnostics;

/// <summary>Provides version information for a physical file on disk.</summary>
public class FileVersionInfo {

  /// <summary>Gets the comments associated with the file.</summary>
  public string Comments { get; }

  /// <summary>Gets the name of the company that produced the file.</summary>
  public string CompanyName { get; }

  /// <summary>Gets the build number of the file.</summary>
  public int FileBuildPart { get; }

  /// <summary>Gets the description of the file.</summary>
  public string FileDescription { get; }

  /// <summary>Gets the major part of the version number.</summary>
  public int FileMajorPart { get; }

  /// <summary>Gets the minor part of the version number of the file.</summary>
  public int FileMinorPart { get; }

  /// <summary>Gets the name of the file that this instance of `System.Diagnostics.FileVersionInfo` describes.</summary>
  public string FileName { get; }

  /// <summary>Gets the file private part number.</summary>
  public int FilePrivatePart { get; }

  /// <summary>Gets the file version number.</summary>
  public string FileVersion { get; }

  /// <summary>Gets the internal name of the file, if one exists.</summary>
  public string InternalName { get; }

  /// <summary>Gets a value that specifies whether the file contains debugging information or is compiled with debugging features enabled.</summary>
  public bool IsDebug { get; }

  /// <summary>Gets a value that specifies whether the file has been modified and is not identical to the original shipping file of the same version number.</summary>
  public bool IsPatched { get; }

  /// <summary>Gets a value that specifies whether the file is a development version, rather than a commercially released product.</summary>
  public bool IsPreRelease { get; }

  /// <summary>Gets a value that specifies whether the file was built using standard release procedures.</summary>
  public bool IsPrivateBuild { get; }

  /// <summary>Gets a value that specifies whether the file is a special build.</summary>
  public bool IsSpecialBuild { get; }

  /// <summary>Gets the default language string for the version info block.</summary>
  public string Language { get; }

  /// <summary>Gets all copyright notices that apply to the specified file.</summary>
  public string LegalCopyright { get; }

  /// <summary>Gets the trademarks and registered trademarks that apply to the file.</summary>
  public string LegalTrademarks { get; }

  /// <summary>Gets the name the file was created with.</summary>
  public string OriginalFilename { get; }

  /// <summary>Gets information about a private version of the file.</summary>
  public string PrivateBuild { get; }

  /// <summary>Gets the build number of the product this file is associated with.</summary>
  public int ProductBuildPart { get; }

  /// <summary>Gets the major part of the version number for the product this file is associated with.</summary>
  public int ProductMajorPart { get; }

  /// <summary>Gets the minor part of the version number for the product the file is associated with.</summary>
  public int ProductMinorPart { get; }

  /// <summary>Gets the name of the product this file is distributed with.</summary>
  public string ProductName { get; }

  /// <summary>Gets the private part number of the product this file is associated with.</summary>
  public int ProductPrivatePart { get; }

  /// <summary>Gets the version of the product this file is distributed with.</summary>
  public string ProductVersion { get; }

  /// <summary>Gets the special build information for the file.</summary>
  public string SpecialBuild { get; }

  /// <summary>Returns a `System.Diagnostics.FileVersionInfo` representing the version information associated with the specified file.</summary>
  /// <param name="fileName">The path and name of the file to retrieve version information for.</param>
  /// <returns>A `System.Diagnostics.FileVersionInfo` containing information about the file. If the file did not contain version information, the `System.Diagnostics.FileVersionInfo` contains only the name of the file requested.</returns>
  /// <exception cref="T:System.IO.FileNotFoundException">`fileName` does not exist or cannot be accessed.</exception>
  public static FileVersionInfo GetVersionInfo(string fileName);

  /// <summary>Returns a partial list of properties in the `System.Diagnostics.FileVersionInfo` and their values.</summary>
  /// <returns>A list of the following properties in this class and their values: `System.Diagnostics.FileVersionInfo.FileName`, `System.Diagnostics.FileVersionInfo.InternalName`, `System.Diagnostics.FileVersionInfo.OriginalFilename`, `System.Diagnostics.FileVersionInfo.FileVersion`, `System.Diagnostics.FileVersionInfo.FileDescription`, `System.Diagnostics.FileVersionInfo.ProductName`, `System.Diagnostics.FileVersionInfo.ProductVersion`, `System.Diagnostics.FileVersionInfo.IsDebug`, `System.Diagnostics.FileVersionInfo.IsPatched`, `System.Diagnostics.FileVersionInfo.IsPreRelease`, `System.Diagnostics.FileVersionInfo.IsPrivateBuild`, `System.Diagnostics.FileVersionInfo.IsSpecialBuild`, `System.Diagnostics.FileVersionInfo.Language`. If the file did not contain version information, `System.Diagnostics.FileVersionInfo.FileName` will still contain the name of the file requested, Boolean values will be `false`, and the other version-related values will be empty.</returns>
  public string ToString();
}
