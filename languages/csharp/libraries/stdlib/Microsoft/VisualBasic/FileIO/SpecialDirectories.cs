using Microsoft.VisualBasic.FileIO;

/// <summary>Provides properties for accessing commonly referenced directories.</summary>
public class SpecialDirectories {

  /// <summary>Gets a path name pointing to the Application Data directory for the all users.</summary>
  /// <exception cref="T:System.Security.Permissions.EnvironmentPermission">Controls access to system and user environment variables. Associated enumeration: `System.Security.Permissions.PermissionState.Unrestricted`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the Application Data directory for the all users.</returns>
  public static string AllUsersApplicationData { get; }

  /// <summary>Gets a path name pointing to the Application Data directory for the current user.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the Application Data directory for the current user.</returns>
  public static string CurrentUserApplicationData { get; }

  /// <summary>Gets a path name pointing to the Desktop directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the Desktop directory.</returns>
  public static string Desktop { get; }

  /// <summary>Gets a path name pointing to the My Documents directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the My Documents directory.</returns>
  public static string MyDocuments { get; }

  /// <summary>Gets a path name pointing to the My Music directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the My Music directory.</returns>
  public static string MyMusic { get; }

  /// <summary>Gets a path name pointing to the My Pictures directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the My Pictures directory.</returns>
  public static string MyPictures { get; }

  /// <summary>Gets a path pointing to the Program Files directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the Program Files directory.</returns>
  public static string ProgramFiles { get; }

  /// <summary>Gets a path name pointing to the Programs directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the Programs directory.</returns>
  public static string Programs { get; }

  /// <summary>Gets a path name pointing to the Temp directory.</summary>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The path is empty, usually because the operating system does not support the directory.</exception>
  /// <returns>The path to the Temp directory.</returns>
  public static string Temp { get; }

  /// <summary>Returns an instance of the `Microsoft.VisualBasic.MyServices.FileSystemProxy.SpecialDirectories` class.</summary>
  public SpecialDirectories();
}
