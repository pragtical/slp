using System.IO.IsolatedStorage;

/// <summary>Represents an isolated storage area containing files and directories.</summary>
public class IsolatedStorageFile : IsolatedStorage {

  /// <summary>Gets a value that represents the amount of free space available for isolated storage.</summary>
  /// <exception cref="T:System.InvalidOperationException">The isolated store is closed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>The available free space for isolated storage, in bytes.</returns>
  public long AvailableFreeSpace { get; }

  /// <summary>Gets the current size of the isolated storage.</summary>
  /// <exception cref="T:System.InvalidOperationException">The property is unavailable. The current store has a roaming scope or is not open.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current object size is undefined.</exception>
  /// <returns>The total number of bytes of storage currently in use within the isolated storage scope.</returns>
  public ulong CurrentSize { get; }

  /// <summary>Gets a value that indicates whether isolated storage is enabled.</summary>
  /// <returns>`true` in all cases.</returns>
  public static bool IsEnabled { get; }

  /// <summary>Gets a value representing the maximum amount of space available for isolated storage within the limits established by the quota.</summary>
  /// <exception cref="T:System.InvalidOperationException">The property is unavailable. `System.IO.IsolatedStorage.IsolatedStorageFile.MaximumSize` cannot be determined without evidence from the assembly's creation. The evidence could not be determined when the object was created.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage error occurred.</exception>
  /// <returns>The limit of isolated storage space in bytes.</returns>
  public ulong MaximumSize { get; }

  /// <summary>Gets a value that represents the maximum amount of space available for isolated storage.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>The limit of isolated storage space, in bytes.</returns>
  public long Quota { get; }

  /// <summary>Gets a value that represents the amount of the space used for isolated storage.</summary>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>The used isolated storage space, in bytes.</returns>
  public long UsedSize { get; }

  /// <summary>Closes a store previously opened with `System.IO.IsolatedStorage.IsolatedStorageFile.GetStore(System.IO.IsolatedStorage.IsolatedStorageScope,System.Type,System.Type)`, `System.IO.IsolatedStorage.IsolatedStorageFile.GetUserStoreForAssembly`, or `System.IO.IsolatedStorage.IsolatedStorageFile.GetUserStoreForDomain`.</summary>
  public void Close();

  /// <summary>Copies an existing file to a new file.</summary>
  /// <param name="sourceFileName">The name of the file to copy.</param>
  /// <param name="destinationFileName">The name of the destination file. This cannot be a directory or an existing file.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` or `destinationFileName` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled. -or- `destinationFileName` exists. -or- An I/O error has occurred.</exception>
  public void CopyFile(string sourceFileName, string destinationFileName);

  /// <summary>Copies an existing file to a new file, and optionally overwrites an existing file.</summary>
  /// <param name="sourceFileName">The name of the file to copy.</param>
  /// <param name="destinationFileName">The name of the destination file. This cannot be a directory.</param>
  /// <param name="overwrite">`true` if the destination file can be overwritten; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` or `destinationFileName` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled. -or- An I/O error has occurred.</exception>
  public void CopyFile(string sourceFileName, string destinationFileName, bool overwrite);

  /// <summary>Creates a directory in the isolated storage scope.</summary>
  /// <param name="dir">The relative path of the directory to create within the isolated storage scope.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The current code has insufficient permissions to create isolated storage directory.</exception>
  /// <exception cref="T:System.ArgumentNullException">The directory path is `null`.</exception>
  public void CreateDirectory(string dir);

  /// <summary>Creates a file in the isolated store.</summary>
  /// <param name="path">The relative path of the file to create.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is malformed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory in `path` does not exist.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>A new isolated storage file.</returns>
  public IsolatedStorageFileStream CreateFile(string path);

  /// <summary>Deletes a directory in the isolated storage scope.</summary>
  /// <param name="dir">The relative path of the directory to delete within the isolated storage scope.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The directory could not be deleted.</exception>
  /// <exception cref="T:System.ArgumentNullException">The directory path was `null`.</exception>
  public void DeleteDirectory(string dir);

  /// <summary>Deletes a file in the isolated storage scope.</summary>
  /// <param name="file">The relative path of the file to delete within the isolated storage scope.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The target file is open or the path is incorrect.</exception>
  /// <exception cref="T:System.ArgumentNullException">The file path is `null`.</exception>
  public void DeleteFile(string file);

  /// <summary>Determines whether the specified path refers to an existing directory in the isolated store.</summary>
  /// <param name="path">The path to test.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store is closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <returns>`true` if `path` refers to an existing directory in the isolated store and is not `null`; otherwise, `false`.</returns>
  public bool DirectoryExists(string path);

  /// <summary>Releases all resources used by the `System.IO.IsolatedStorage.IsolatedStorageFile`.</summary>
  public void Dispose();

  /// <summary>Determines whether the specified path refers to an existing file in the isolated store.</summary>
  /// <param name="path">The path and file name to test.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store is closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed.</exception>
  /// <returns>`true` if `path` refers to an existing file in the isolated store and is not `null`; otherwise, `false`.</returns>
  public bool FileExists(string path);

  /// <summary>Returns the creation date and time of a specified file or directory.</summary>
  /// <param name="path">The path to the file or directory for which to obtain creation date and time information.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <returns>The creation date and time for the specified file or directory. This value is expressed in local time.</returns>
  public DateTimeOffset GetCreationTime(string path);

  /// <summary>Enumerates the directories at the root of an isolated store.</summary>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store is closed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Caller does not have permission to enumerate directories.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">One or more directories are not found.</exception>
  /// <returns>An array of relative paths of directories at the root of the isolated store. A zero-length array specifies that there are no directories at the root.</returns>
  public string[] GetDirectoryNames();

  /// <summary>Enumerates the directories in an isolated storage scope that match a given search pattern.</summary>
  /// <param name="searchPattern">A search pattern. Both single-character ("?") and multi-character ("*") wildcards are supported.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store is closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Caller does not have permission to enumerate directories resolved from `searchPattern`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory or directories specified by `searchPattern` are not found.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed.</exception>
  /// <returns>An array of the relative paths of directories in the isolated storage scope that match `searchPattern`. A zero-length array specifies that there are no directories that match.</returns>
  public string[] GetDirectoryNames(string searchPattern);

  /// <summary>Gets the enumerator for the `System.IO.IsolatedStorage.IsolatedStorageFile` stores within an isolated storage scope.</summary>
  /// <param name="scope">Represents the `System.IO.IsolatedStorage.IsolatedStorageScope` for which to return isolated stores. `User` and `User|Roaming` are the only `IsolatedStorageScope` combinations supported.</param>
  /// <returns>Enumerator for the `System.IO.IsolatedStorage.IsolatedStorageFile` stores within the specified isolated storage scope.</returns>
  public static IEnumerator GetEnumerator(IsolatedStorageScope scope);

  /// <summary>Enumerates the file names at the root of an isolated store.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">File paths from the isolated store root cannot be determined.</exception>
  /// <returns>An array of relative paths of files at the root of the isolated store. A zero-length array specifies that there are no files at the root.</returns>
  public string[] GetFileNames();

  /// <summary>Gets the file names that match a search pattern.</summary>
  /// <param name="searchPattern">A search pattern. Both single-character ("?") and multi-character ("*") wildcards are supported.</param>
  /// <exception cref="T:System.ArgumentNullException">`searchPattern` is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The file path specified by `searchPattern` cannot be found.</exception>
  /// <returns>An array of relative paths of files in the isolated storage scope that match `searchPattern`. A zero-length array specifies that there are no files that match.</returns>
  public string[] GetFileNames(string searchPattern);

  /// <summary>Returns the date and time a specified file or directory was last accessed.</summary>
  /// <param name="path">The path to the file or directory for which to obtain last access date and time information.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <returns>The date and time that the specified file or directory was last accessed. This value is expressed in local time.</returns>
  public DateTimeOffset GetLastAccessTime(string path);

  /// <summary>Returns the date and time a specified file or directory was last written to.</summary>
  /// <param name="path">The path to the file or directory for which to obtain last write date and time information.</param>
  /// <exception cref="T:System.ArgumentException">`path` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <returns>The date and time that the specified file or directory was last written to. This value is expressed in local time.</returns>
  public DateTimeOffset GetLastWriteTime(string path);

  /// <summary>Obtains machine-scoped isolated storage corresponding to the calling code's application identity.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The application identity of the caller could not be determined. -or- The granted permission set for the application domain could not be determined. -or- An isolated storage location cannot be initialized.</exception>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <returns>An object corresponding to the isolated storage scope based on the calling code's application identity.</returns>
  public static IsolatedStorageFile GetMachineStoreForApplication();

  /// <summary>Obtains machine-scoped isolated storage corresponding to the calling code's assembly identity.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage location cannot be initialized.</exception>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <returns>An object corresponding to the isolated storage scope based on the calling code's assembly identity.</returns>
  public static IsolatedStorageFile GetMachineStoreForAssembly();

  /// <summary>Obtains machine-scoped isolated storage corresponding to the application domain identity and the assembly identity.</summary>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The store failed to open. -or- The assembly specified has insufficient permissions to create isolated stores. -or- The permissions for the application domain cannot be determined. -or- An isolated storage location cannot be initialized.</exception>
  /// <returns>An object corresponding to the `System.IO.IsolatedStorage.IsolatedStorageScope`, based on a combination of the application domain identity and the assembly identity.</returns>
  public static IsolatedStorageFile GetMachineStoreForDomain();

  /// <summary>Obtains isolated storage corresponding to the given application identity.</summary>
  /// <param name="scope">A bitwise combination of the enumeration values.</param>
  /// <param name="applicationIdentity">An object that contains evidence for the application identity.</param>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `applicationIdentity` identity has not been passed in.</exception>
  /// <exception cref="T:System.ArgumentException">The `scope` is invalid.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage location cannot be initialized. -or- `scope` contains the enumeration value `System.IO.IsolatedStorage.IsolatedStorageScope.Application`, but the application identity of the caller cannot be determined,because the `System.AppDomain.ActivationContext` for the current application domain returned `null`. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Domain`, but the permissions for the application domain cannot be determined. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Assembly`, but the permissions for the calling assembly cannot be determined.</exception>
  /// <returns>An object that represents the parameters.</returns>
  public static IsolatedStorageFile GetStore(IsolatedStorageScope scope, object applicationIdentity);

  /// <summary>Obtains the isolated storage corresponding to the given application domain and assembly evidence objects.</summary>
  /// <param name="scope">A bitwise combination of the enumeration values.</param>
  /// <param name="domainIdentity">An object that contains evidence for the application domain identity.</param>
  /// <param name="assemblyIdentity">An object that contains evidence for the code assembly identity.</param>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.ArgumentNullException">Neither `domainIdentity` nor `assemblyIdentity` has been passed in. This verifies that the correct constructor is being used. -or- Either `domainIdentity` or `assemblyIdentity` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `scope` is invalid.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage location cannot be initialized. -or- `scope` contains the enumeration value `System.IO.IsolatedStorage.IsolatedStorageScope.Application`, but the application identity of the caller cannot be determined, because the `System.AppDomain.ActivationContext` for the current application domain returned `null`. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Domain`, but the permissions for the application domain cannot be determined. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Assembly`, but the permissions for the calling assembly cannot be determined.</exception>
  /// <returns>An object that represents the parameters.</returns>
  public static IsolatedStorageFile GetStore(IsolatedStorageScope scope, object domainIdentity, object assemblyIdentity);

  /// <summary>Obtains isolated storage corresponding to the isolation scope and the application identity object.</summary>
  /// <param name="scope">A bitwise combination of the enumeration values.</param>
  /// <param name="applicationEvidenceType">An object that contains the application identity.</param>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `applicationEvidenceType` identity has not been passed in.</exception>
  /// <exception cref="T:System.ArgumentException">The `scope` is invalid.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage location cannot be initialized. -or- `scope` contains the enumeration value `System.IO.IsolatedStorage.IsolatedStorageScope.Application`, but the application identity of the caller cannot be determined, because the `System.AppDomain.ActivationContext` for the current application domain returned `null`. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Domain`, but the permissions for the application domain cannot be determined. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Assembly`, but the permissions for the calling assembly cannot be determined.</exception>
  /// <returns>An object that represents the parameters.</returns>
  public static IsolatedStorageFile GetStore(IsolatedStorageScope scope, Type applicationEvidenceType);

  /// <summary>Obtains isolated storage corresponding to the isolated storage scope given the application domain and assembly evidence types.</summary>
  /// <param name="scope">A bitwise combination of the enumeration values.</param>
  /// <param name="domainEvidenceType">The type of the `System.Security.Policy.Evidence` that you can chose from the list of `System.Security.Policy.Evidence` present in the domain of the calling application. `null` lets the `System.IO.IsolatedStorage.IsolatedStorage` object choose the evidence.</param>
  /// <param name="assemblyEvidenceType">The type of the `System.Security.Policy.Evidence` that you can chose from the list of `System.Security.Policy.Evidence` present in the domain of the calling application. `null` lets the `System.IO.IsolatedStorage.IsolatedStorage` object choose the evidence.</param>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.ArgumentException">The `scope` is invalid.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The evidence type provided is missing in the assembly evidence list. -or- An isolated storage location cannot be initialized. -or- `scope` contains the enumeration value `System.IO.IsolatedStorage.IsolatedStorageScope.Application`, but the application identity of the caller cannot be determined, because the `System.AppDomain.ActivationContext` for the current application domain returned `null`. -or- `scope` contains the value `System.IO.IsolatedStorage.IsolatedStorageScope.Domain`, but the permissions for the application domain cannot be determined. -or- `scope` contains `System.IO.IsolatedStorage.IsolatedStorageScope.Assembly`, but the permissions for the calling assembly cannot be determined.</exception>
  /// <returns>An object that represents the parameters.</returns>
  public static IsolatedStorageFile GetStore(IsolatedStorageScope scope, Type domainEvidenceType, Type assemblyEvidenceType);

  /// <summary>Obtains user-scoped isolated storage corresponding to the calling code's application identity.</summary>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage location cannot be initialized. -or- The application identity of the caller cannot be determined, because the `System.AppDomain.ActivationContext` property returned `null`. -or- The permissions for the application domain cannot be determined.</exception>
  /// <returns>An object corresponding to the isolated storage scope based on the calling code's assembly identity.</returns>
  public static IsolatedStorageFile GetUserStoreForApplication();

  /// <summary>Obtains user-scoped isolated storage corresponding to the calling code's assembly identity.</summary>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">An isolated storage location cannot be initialized. -or- The permissions for the calling assembly cannot be determined.</exception>
  /// <returns>An object corresponding to the isolated storage scope based on the calling code's assembly identity.</returns>
  public static IsolatedStorageFile GetUserStoreForAssembly();

  /// <summary>Obtains user-scoped isolated storage corresponding to the application domain identity and assembly identity.</summary>
  /// <exception cref="T:System.Security.SecurityException">Sufficient isolated storage permissions have not been granted.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The store failed to open. -or- The assembly specified has insufficient permissions to create isolated stores. -or- An isolated storage location cannot be initialized. -or- The permissions for the application domain cannot be determined.</exception>
  /// <returns>An object corresponding to the `System.IO.IsolatedStorage.IsolatedStorageScope`, based on a combination of the application domain identity and the assembly identity.</returns>
  public static IsolatedStorageFile GetUserStoreForDomain();

  /// <summary>Obtains a user-scoped isolated store for use by applications in a virtual host domain.</summary>
  /// <returns>The isolated storage file that corresponds to the isolated storage scope based on the calling code's application identity.</returns>
  public static IsolatedStorageFile GetUserStoreForSite();

  /// <summary>Enables an application to explicitly request a larger quota size, in bytes.</summary>
  /// <param name="newQuotaSize">The requested size, in bytes.</param>
  /// <exception cref="T:System.ArgumentException">`newQuotaSize` is less than current quota size.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`newQuotaSize` is less than zero, or less than or equal to the current quota size.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current scope is not for an application user.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <returns>`true` if the new quota is accepted; otherwise, `false`.</returns>
  public bool IncreaseQuotaTo(long newQuotaSize);

  /// <summary>Moves a specified directory and its contents to a new location.</summary>
  /// <param name="sourceDirectoryName">The name of the directory to move.</param>
  /// <param name="destinationDirectoryName">The path to the new location for `sourceDirectoryName`. This cannot be the path to an existing directory.</param>
  /// <exception cref="T:System.ArgumentException">`sourceDirectoryName` or `destinationDirectoryName` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceDirectoryName` or `destinationDirectoryName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">`sourceDirectoryName` does not exist.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled. -or- `destinationDirectoryName` already exists. -or- `sourceDirectoryName` and `destinationDirectoryName` refer to the same directory.</exception>
  public void MoveDirectory(string sourceDirectoryName, string destinationDirectoryName);

  /// <summary>Moves a specified file to a new location, and optionally lets you specify a new file name.</summary>
  /// <param name="sourceFileName">The name of the file to move.</param>
  /// <param name="destinationFileName">The path to the new location for the file. If a file name is included, the moved file will have that name.</param>
  /// <exception cref="T:System.ArgumentException">`sourceFileName` or `destinationFileName` is a zero-length string, contains only white space, or contains one or more invalid characters defined by the `System.IO.Path.GetInvalidPathChars` method.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceFileName` or `destinationFileName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The isolated store has been closed.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`sourceFileName` was not found.</exception>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  public void MoveFile(string sourceFileName, string destinationFileName);

  /// <summary>Opens a file in the specified mode.</summary>
  /// <param name="path">The relative path of the file within the isolated store.</param>
  /// <param name="mode">One of the enumeration values that specifies how to open the file.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is malformed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory in `path` does not exist.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>A file that is opened in the specified mode, with read/write access, and is unshared.</returns>
  public IsolatedStorageFileStream OpenFile(string path, FileMode mode);

  /// <summary>Opens a file in the specified mode with the specified read/write access.</summary>
  /// <param name="path">The relative path of the file within the isolated store.</param>
  /// <param name="mode">One of the enumeration values that specifies how to open the file.</param>
  /// <param name="access">One of the enumeration values that specifies whether the file will be opened with read, write, or read/write access.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is malformed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory in `path` does not exist.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileMode.Open`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>A file that is opened in the specified mode and access, and is unshared.</returns>
  public IsolatedStorageFileStream OpenFile(string path, FileMode mode, FileAccess access);

  /// <summary>Opens a file in the specified mode, with the specified read/write access and sharing permission.</summary>
  /// <param name="path">The relative path of the file within the isolated store.</param>
  /// <param name="mode">One of the enumeration values that specifies how to open or create the file.</param>
  /// <param name="access">One of the enumeration values that specifies whether the file will be opened with read, write, or read/write access.</param>
  /// <param name="share">A bitwise combination of enumeration values that specify the type of access other `System.IO.IsolatedStorage.IsolatedStorageFileStream` objects have to this file.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store has been removed. -or- Isolated storage is disabled.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is malformed.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The directory in `path` does not exist.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">No file was found and the `mode` is set to `System.IO.FileInfo.Open(System.IO.FileMode)`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The isolated store has been disposed.</exception>
  /// <returns>A file that is opened in the specified mode and access, and with the specified sharing options.</returns>
  public IsolatedStorageFileStream OpenFile(string path, FileMode mode, FileAccess access, FileShare share);

  /// <summary>Removes the isolated storage scope and all its contents.</summary>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store cannot be deleted.</exception>
  public void Remove();

  /// <summary>Removes the specified isolated storage scope for all identities.</summary>
  /// <param name="scope">A bitwise combination of the `System.IO.IsolatedStorage.IsolatedStorageScope` values.</param>
  /// <exception cref="T:System.IO.IsolatedStorage.IsolatedStorageException">The isolated store cannot be removed.</exception>
  public static void Remove(IsolatedStorageScope scope);
}
