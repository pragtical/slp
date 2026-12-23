using System.IO;

/// <summary>Provides Windows-specific static extension methods for manipulating Access Control List (ACL) security attributes for files and directories.</summary>
public class FileSystemAclExtensions {

  /// <summary>Creates a new directory, ensuring it is created with the specified directory security. If the directory already exists, nothing is done.</summary>
  /// <param name="directoryInfo">A directory that does not exist yet that will be created by the method.</param>
  /// <param name="directorySecurity">The access control and audit security for the directory.</param>
  /// <exception cref="T:System.ArgumentNullException">`directoryInfo` or `directorySecurity` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Could not find a part of the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the path is denied.</exception>
  public static void Create(DirectoryInfo directoryInfo, DirectorySecurity directorySecurity);

  /// <summary>Creates a new file stream, ensuring it is created with the specified properties and security settings.</summary>
  /// <param name="fileInfo">A file that does not exist yet that will be created by the method.</param>
  /// <param name="mode">One of the enumeration values that specifies how the operating system should open a file.</param>
  /// <param name="rights">One of the enumeration values that defines the access rights to use when creating access and audit rules.</param>
  /// <param name="share">One of the enumeration values for controlling the kind of access other file stream objects can have to the same file.</param>
  /// <param name="bufferSize">The number of bytes buffered for reads and writes to the file.</param>
  /// <param name="options">One of the enumeration values that describes how to create or overwrite the file.</param>
  /// <param name="fileSecurity">An object that determines the access control and audit security for the file.</param>
  /// <exception cref="T:System.ArgumentException">The `rights` and `mode` combination is invalid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fileInfo` or `fileSecurity` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` or `share` are out of their legal enum range. -or- `bufferSize` is not a positive number.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Could not find a part of the path.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the path is denied.</exception>
  /// <returns>A file stream for the newly created file.</returns>
  public static FileStream Create(FileInfo fileInfo, FileMode mode, FileSystemRights rights, FileShare share, int bufferSize, FileOptions options, FileSecurity fileSecurity);

  /// <summary>Creates a directory and returns it, ensuring it is created with the specified directory security. If the directory already exists, the existing directory is returned.</summary>
  /// <param name="directorySecurity">An object that determines the access control and audit security for the directory.</param>
  /// <param name="path">The path of the directory to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`directorySecurity` or `path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is empty.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Could not find a part of the path.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the path is denied.</exception>
  /// <returns>A directory information object representing either a created directory with the provided security properties, or the existing directory.</returns>
  public static DirectoryInfo CreateDirectory(DirectorySecurity directorySecurity, string path);

  /// <summary>Returns the security information of a directory.</summary>
  /// <param name="directoryInfo">The existing directory from which to obtain the security information.</param>
  /// <returns>The security descriptors of all the access control sections of the directory.</returns>
  public static DirectorySecurity GetAccessControl(DirectoryInfo directoryInfo);

  /// <summary>Returns the security information of a directory.</summary>
  /// <param name="directoryInfo">An existing directory from which to obtain the security information.</param>
  /// <param name="includeSections">The desired access control sections to retrieve.</param>
  /// <returns>The security descriptors of the specified access control sections of the directory.</returns>
  public static DirectorySecurity GetAccessControl(DirectoryInfo directoryInfo, AccessControlSections includeSections);

  /// <summary>Returns the security information of a file.</summary>
  /// <param name="fileInfo">The file from which to obtain the security information.</param>
  /// <returns>The security descriptors of all the access control sections of the file.</returns>
  public static FileSecurity GetAccessControl(FileInfo fileInfo);

  /// <summary>Returns the security information of a file.</summary>
  /// <param name="fileInfo">An existing file from which to obtain the security information.</param>
  /// <param name="includeSections">The desired access control sections to retrieve from the file.</param>
  /// <returns>The security descriptors of the specified access control sections of the file.</returns>
  public static FileSecurity GetAccessControl(FileInfo fileInfo, AccessControlSections includeSections);

  /// <summary>Returns the security information of a file.</summary>
  /// <param name="fileStream">An existing file from which to obtain the security information.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileStream` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file stream is closed.</exception>
  /// <returns>The security descriptors of all the access control sections of the file.</returns>
  public static FileSecurity GetAccessControl(FileStream fileStream);

  /// <summary>Changes the security attributes of an existing directory.</summary>
  /// <param name="directoryInfo">An existing directory.</param>
  /// <param name="directorySecurity">The security information to apply to the directory.</param>
  /// <exception cref="T:System.ArgumentNullException">`directorySecurity` is `null`.</exception>
  public static void SetAccessControl(DirectoryInfo directoryInfo, DirectorySecurity directorySecurity);

  /// <summary>Changes the security attributes of an existing file.</summary>
  /// <param name="fileInfo">An existing file.</param>
  /// <param name="fileSecurity">The security information to apply to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileSecurity` is `null`.</exception>
  public static void SetAccessControl(FileInfo fileInfo, FileSecurity fileSecurity);

  /// <summary>Changes the security attributes of an existing file.</summary>
  /// <param name="fileStream">An existing file.</param>
  /// <param name="fileSecurity">The security information to apply to the file.</param>
  /// <exception cref="T:System.ArgumentNullException">`fileStream` or `fileSecurity` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file stream is closed.</exception>
  public static void SetAccessControl(FileStream fileStream, FileSecurity fileSecurity);
}
