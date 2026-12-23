using System;

/// <summary>Provides information about, and means to manipulate, the current environment and platform. This class cannot be inherited.</summary>
public class Environment {

  /// <summary>Gets the command line for this process.</summary>
  /// <returns>A string containing command-line arguments.</returns>
  public static string CommandLine { get; }

  /// <summary>Get the CPU usage, including the process time spent running the application code, the process time spent running the operating system code, and the total time spent running both the application and operating system code.</summary>
  public static ProcessCpuUsage CpuUsage { get; }

  /// <summary>Gets or sets the fully qualified path of the current working directory.</summary>
  /// <exception cref="T:System.ArgumentException">Attempted to set to an empty string ("").</exception>
  /// <exception cref="T:System.ArgumentNullException">Attempted to set to `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">Attempted to set a local path that cannot be found.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the appropriate permission.</exception>
  /// <returns>The directory path.</returns>
  public static string CurrentDirectory { get; set; }

  /// <summary>Gets a unique identifier for the current managed thread.</summary>
  /// <returns>A unique identifier for this managed thread.</returns>
  public static int CurrentManagedThreadId { get; }

  /// <summary>Gets or sets the exit code of the process.</summary>
  /// <returns>A 32-bit signed integer containing the exit code. The default value is 0 (zero), which indicates that the process completed successfully.</returns>
  public static int ExitCode { get; set; }

  /// <summary>Gets a value that indicates whether the current application domain is being unloaded or the common language runtime (CLR) is shutting down.</summary>
  /// <returns>`true` if the current application domain is being unloaded or the CLR is shutting down; otherwise, `false`.</returns>
  public static bool HasShutdownStarted { get; }

  /// <summary>Gets a value that indicates whether the current operating system is a 64-bit operating system.</summary>
  /// <returns>`true` if the operating system is 64-bit; otherwise, `false`.</returns>
  public static bool Is64BitOperatingSystem { get; }

  /// <summary>Gets a value that indicates whether the current process is a 64-bit process.</summary>
  /// <returns>`true` if the process is 64-bit; otherwise, `false`.</returns>
  public static bool Is64BitProcess { get; }

  /// <summary>Gets a value that indicates whether the current process is authorized to perform security-relevant functions.</summary>
  public static bool IsPrivilegedProcess { get; }

  /// <summary>Gets the NetBIOS name of this local computer.</summary>
  /// <exception cref="T:System.InvalidOperationException">The name of this computer cannot be obtained.</exception>
  /// <returns>The name of this computer.</returns>
  public static string MachineName { get; }

  /// <summary>Gets the newline string defined for this environment.</summary>
  /// <returns>`\r\n` for non-Unix platforms, or `\n` for Unix platforms.</returns>
  public static string NewLine { get; }

  /// <summary>Gets the current platform identifier and version number.</summary>
  /// <exception cref="T:System.InvalidOperationException">This property was unable to obtain the system version. -or- The obtained platform identifier is not a member of `System.PlatformID`</exception>
  /// <returns>The platform identifier and version number.</returns>
  public static OperatingSystem OSVersion { get; }

  /// <summary>Gets the unique identifier for the current process.</summary>
  /// <returns>A number that represents the unique identifier for the current process.</returns>
  public static int ProcessId { get; }

  /// <summary>Gets the number of processors available to the current process.</summary>
  /// <returns>The 32-bit signed integer that specifies the number of processors that are available.</returns>
  public static int ProcessorCount { get; }

  /// <summary>Returns the path of the executable that started the currently executing process. Returns `null` when the path is not available.</summary>
  /// <returns>The path of the executable that started the currently executing process.</returns>
  public static string ProcessPath { get; }

  /// <summary>Gets current stack trace information.</summary>
  /// <returns>A string containing stack trace information. This value can be `System.String.Empty`.</returns>
  public static string StackTrace { get; }

  /// <summary>Gets the fully qualified path of the system directory.</summary>
  /// <returns>A string containing a directory path.</returns>
  public static string SystemDirectory { get; }

  /// <summary>Gets the number of bytes in the operating system's memory page.</summary>
  /// <returns>The number of bytes in the system memory page.</returns>
  public static int SystemPageSize { get; }

  /// <summary>Gets the number of milliseconds elapsed since the system started.</summary>
  /// <returns>A 32-bit signed integer containing the amount of time in milliseconds that has passed since the last time the computer was started.</returns>
  public static int TickCount { get; }

  /// <summary>Gets the number of milliseconds elapsed since the system started.</summary>
  /// <returns>The elapsed milliseconds since the system started.</returns>
  public static long TickCount64 { get; }

  /// <summary>Gets the network domain name associated with the current user.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">The operating system does not support retrieving the network domain name.</exception>
  /// <exception cref="T:System.InvalidOperationException">The network domain name cannot be retrieved.</exception>
  /// <returns>The network domain name associated with the current user.</returns>
  public static string UserDomainName { get; }

  /// <summary>Gets a value indicating whether the current process is running in user interactive mode.</summary>
  /// <returns>`true` if the current process is running in user interactive mode; otherwise, `false`.</returns>
  public static bool UserInteractive { get; }

  /// <summary>Gets the user name of the person who is associated with the current thread.</summary>
  /// <returns>The user name of the person who is associated with the current thread.</returns>
  public static string UserName { get; }

  /// <summary>Gets a version consisting of the major, minor, build, and revision numbers of the common language runtime.</summary>
  /// <returns>The version of the common language runtime.</returns>
  public static Version Version { get; }

  /// <summary>Gets the amount of physical memory mapped to the process context.</summary>
  /// <returns>A 64-bit signed integer containing the number of bytes of physical memory mapped to the process context.</returns>
  public static long WorkingSet { get; }

  /// <summary>Terminates this process and returns an exit code to the operating system.</summary>
  /// <param name="exitCode">The exit code to return to the operating system. Use 0 (zero) to indicate that the process completed successfully.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have sufficient security permission to perform this function.</exception>
  public static void Exit(int exitCode);

  /// <summary>Replaces the name of each environment variable embedded in the specified string with the string equivalent of the value of the variable, then returns the resulting string.</summary>
  /// <param name="name">A string containing the names of zero or more environment variables. Each environment variable is quoted with the percent sign character (%).</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A string with each environment variable replaced by its value.</returns>
  public static string ExpandEnvironmentVariables(string name);

  /// <summary>Immediately terminates the process before reporting an error message. For Windows, the error message is written to the Windows Application event log, and the message is included in error reporting to Microsoft. For Unix-like systems, the message, alongside the stack trace, is written to the standard error stream.</summary>
  /// <param name="message">A message that explains why the process was terminated, or `null` if no explanation is provided.</param>
  public static void FailFast(string message);

  /// <summary>Immediately terminates the process before reporting an error message. For Windows, the error message is written to the Windows Application event log, and the message and exception information is included in error reporting to Microsoft. For Unix-like systems, the message alongside the stack trace is written to the standard error stream.</summary>
  /// <param name="message">A message that explains why the process was terminated, or `null` if no explanation is provided.</param>
  /// <param name="exception">An exception that represents the error that caused the termination. This is typically the exception in a `catch` block.</param>
  public static void FailFast(string message, Exception exception);

  /// <summary>Returns a string array containing the command-line arguments for the current process.</summary>
  /// <exception cref="T:System.NotSupportedException">The system does not support command-line arguments.</exception>
  /// <returns>An array of strings where each element contains a command-line argument. The first element is the executable file name, and the following zero or more elements contain the remaining command-line arguments.</returns>
  public static string[] GetCommandLineArgs();

  /// <summary>Retrieves the value of an environment variable from the current process.</summary>
  /// <param name="variable">The name of the environment variable.</param>
  /// <exception cref="T:System.ArgumentNullException">`variable` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to perform this operation.</exception>
  /// <returns>The value of the environment variable specified by `variable`, or `null` if the environment variable is not found.</returns>
  public static string GetEnvironmentVariable(string variable);

  /// <summary>Retrieves the value of an environment variable from the current process or from the Windows operating system registry key for the current user or local machine.</summary>
  /// <param name="variable">The name of an environment variable.</param>
  /// <param name="target">One of the `System.EnvironmentVariableTarget` values. Only `System.EnvironmentVariableTarget.Process` is supported on .NET running on Unix-like systems.</param>
  /// <exception cref="T:System.ArgumentNullException">`variable` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`target` is not a valid `System.EnvironmentVariableTarget` value.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to perform this operation.</exception>
  /// <returns>The value of the environment variable specified by the `variable` and `target` parameters, or `null` if the environment variable is not found.</returns>
  public static string GetEnvironmentVariable(string variable, EnvironmentVariableTarget target);

  /// <summary>Retrieves all environment variable names and their values from the current process.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to perform this operation.</exception>
  /// <exception cref="T:System.OutOfMemoryException">The buffer is out of memory.</exception>
  /// <returns>A dictionary that contains all environment variable names and their values; otherwise, an empty dictionary if no environment variables are found.</returns>
  public static IDictionary GetEnvironmentVariables();

  /// <summary>Retrieves all environment variable names and their values from the current process, or from the Windows operating system registry key for the current user or local machine.</summary>
  /// <param name="target">One of the `System.EnvironmentVariableTarget` values. Only `System.EnvironmentVariableTarget.Process` is supported on .NET running on Unix-like systems.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to perform this operation for the specified value of `target`.</exception>
  /// <exception cref="T:System.ArgumentException">`target` contains an illegal value.</exception>
  /// <returns>A dictionary that contains all environment variable names and their values from the source specified by the `target` parameter; otherwise, an empty dictionary if no environment variables are found.</returns>
  public static IDictionary GetEnvironmentVariables(EnvironmentVariableTarget target);

  /// <summary>Gets the path to the specified system special folder.</summary>
  /// <param name="folder">One of the enumeration values that identifies a system special folder.</param>
  /// <exception cref="T:System.ArgumentException">`folder` is not a member of `System.Environment.SpecialFolder`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is not supported.</exception>
  /// <returns>The path to the specified system special folder, if that folder physically exists on your computer; otherwise, an empty string (""). A folder will not physically exist if the operating system did not create it, the existing folder was deleted, or the folder is a virtual directory, such as My Computer, which does not correspond to a physical path.</returns>
  public static string GetFolderPath(SpecialFolder folder);

  /// <summary>Gets the path to the specified system special folder using a specified option for accessing special folders.</summary>
  /// <param name="folder">One of the enumeration values that identifies a system special folder.</param>
  /// <param name="option">One of the enumeration values that specifies options to use for accessing a special folder.</param>
  /// <exception cref="T:System.ArgumentException">`folder` is not a member of `System.Environment.SpecialFolder`. -or- `option` is not a member of `System.Environment.SpecialFolderOption`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The current platform is not supported.</exception>
  /// <returns>The path to the specified system special folder, if that folder physically exists on your computer; otherwise, an empty string (""). A folder will not physically exist if the operating system did not create it, the existing folder was deleted, or the folder is a virtual directory, such as My Computer, which does not correspond to a physical path.</returns>
  public static string GetFolderPath(SpecialFolder folder, SpecialFolderOption option);

  /// <summary>Retrieves the names of the logical drives on this computer.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurs.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions.</exception>
  /// <returns>An array of strings representing the logical drive names.</returns>
  public static string[] GetLogicalDrives();

  /// <summary>Creates, modifies, or deletes an environment variable stored in the current process.</summary>
  /// <param name="variable">The name of an environment variable.</param>
  /// <param name="value">A value to assign to `variable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`variable` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`variable` contains a zero-length string, an initial hexadecimal zero character (0x00), or an equal sign ("="). -or- The length of `variable` or `value` is greater than or equal to 32,767 characters. -or- An error occurred during the execution of this operation.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to perform this operation.</exception>
  public static void SetEnvironmentVariable(string variable, string value);

  /// <summary>Creates, modifies, or deletes an environment variable stored in the current process or in the Windows operating system registry key reserved for the current user or local machine.</summary>
  /// <param name="variable">The name of an environment variable.</param>
  /// <param name="value">A value to assign to `variable`.</param>
  /// <param name="target">One of the enumeration values that specifies the location of the environment variable.</param>
  /// <exception cref="T:System.ArgumentNullException">`variable` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`variable` contains a zero-length string, an initial hexadecimal zero character (0x00), or an equal sign ("="). -or- The length of `variable` is greater than or equal to 32,767 characters. -or- `target` is not a member of the `System.EnvironmentVariableTarget` enumeration. -or- `target` is `System.EnvironmentVariableTarget.Machine` or `System.EnvironmentVariableTarget.User`, and the length of `variable` is greater than or equal to 255. -or- `target` is `System.EnvironmentVariableTarget.Process` and the length of `value` is greater than or equal to 32,767 characters. -or- An error occurred during the execution of this operation.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission to perform this operation.</exception>
  public static void SetEnvironmentVariable(string variable, string value, EnvironmentVariableTarget target);

  /// <summary>Represents the CPU usage statistics of a process.</summary>
  public struct ProcessCpuUsage {

    /// <summary>Gets the amount of time the process has spent running code inside the operating system code.</summary>
    public TimeSpan PrivilegedTime { get; }

    /// <summary>Gets the amount of time the process has spent utilizing the CPU, including the process time spent in the application code and in the operating system code.</summary>
    public TimeSpan TotalTime { get; }

    /// <summary>Gets the amount of time the associated process has spent running code inside the application portion of the process (not the operating system code).</summary>
    public TimeSpan UserTime { get; }
  }

  /// <summary>Specifies enumerated Constant Special Item ID List (CSIDL) values used to retrieve directory paths to system special folders.</summary>
  public enum SpecialFolder {

    /// <summary>The logical Desktop rather than the physical file system location.</summary>
    Desktop,

    /// <summary>The directory that contains the user's program groups.</summary>
    Programs,

    /// <summary>The My Documents folder. This member is equivalent to `System.Environment.SpecialFolder.Personal`.</summary>
    MyDocuments,

    /// <summary>The directory that serves as a common repository for documents. This member is equivalent to `System.Environment.SpecialFolder.MyDocuments`.</summary>
    Personal,

    /// <summary>The directory that serves as a common repository for the user's favorite items.</summary>
    Favorites,

    /// <summary>The directory that corresponds to the user's Startup program group. The system starts these programs whenever a user logs on or starts Windows.</summary>
    Startup,

    /// <summary>The directory that contains the user's most recently used documents.</summary>
    Recent,

    /// <summary>The directory that contains the Send To menu items.</summary>
    SendTo,

    /// <summary>The directory that contains the Start menu items.</summary>
    StartMenu,

    /// <summary>The My Music folder.</summary>
    MyMusic,

    /// <summary>The file system directory that serves as a repository for videos that belong to a user.</summary>
    MyVideos,

    /// <summary>The directory used to physically store file objects on the desktop. Do not confuse this directory with the desktop folder itself, which is a virtual folder.</summary>
    DesktopDirectory,

    /// <summary>The My Computer folder. When passed to the `Environment.GetFolderPath` method, the `MyComputer` enumeration member always yields the empty string ("") because no path is defined for the My Computer folder.</summary>
    MyComputer,

    /// <summary>A file system directory that contains the link objects that may exist in the My Network Places virtual folder.</summary>
    NetworkShortcuts,

    /// <summary>A virtual folder that contains fonts.</summary>
    Fonts,

    /// <summary>The directory that serves as a common repository for document templates.</summary>
    Templates,

    /// <summary>The file system directory that contains the programs and folders that appear on the Start menu for all users.</summary>
    CommonStartMenu,

    /// <summary>A folder for components that are shared across applications.</summary>
    CommonPrograms,

    /// <summary>The file system directory that contains the programs that appear in the Startup folder for all users.</summary>
    CommonStartup,

    /// <summary>The file system directory that contains files and folders that appear on the desktop for all users.</summary>
    CommonDesktopDirectory,

    /// <summary>The directory that serves as a common repository for application-specific data for the current roaming user. A roaming user works on more than one computer on a network. A roaming user's profile is kept on a server on the network and is loaded onto a system when the user logs on.</summary>
    ApplicationData,

    /// <summary>The file system directory that contains the link objects that can exist in the Printers virtual folder.</summary>
    PrinterShortcuts,

    /// <summary>The directory that serves as a common repository for application-specific data that is used by the current, non-roaming user.</summary>
    LocalApplicationData,

    /// <summary>The directory that serves as a common repository for temporary Internet files.</summary>
    InternetCache,

    /// <summary>The directory that serves as a common repository for Internet cookies.</summary>
    Cookies,

    /// <summary>The directory that serves as a common repository for Internet history items.</summary>
    History,

    /// <summary>The directory that serves as a common repository for application-specific data that is used by all users.</summary>
    CommonApplicationData,

    /// <summary>The Windows directory or SYSROOT. This corresponds to the %windir% or %SYSTEMROOT% environment variables.</summary>
    Windows,

    /// <summary>The System directory.</summary>
    System,

    /// <summary>The program files directory. In a non-x86 process, passing `System.Environment.SpecialFolder.ProgramFiles` to the `System.Environment.GetFolderPath(System.Environment.SpecialFolder)` method returns the path for non-x86 programs. To get the x86 program files directory in a non-x86 process, use the `System.Environment.SpecialFolder.ProgramFilesX86` member.</summary>
    ProgramFiles,

    /// <summary>The My Pictures folder.</summary>
    MyPictures,

    /// <summary>The user's profile folder. Applications should not create files or folders at this level; they should put their data under the locations referred to by `System.Environment.SpecialFolder.ApplicationData`.</summary>
    UserProfile,

    /// <summary>The Windows System folder.</summary>
    SystemX86,

    /// <summary>The x86 Program Files folder.</summary>
    ProgramFilesX86,

    /// <summary>The directory for components that are shared across applications. To get the x86 common program files directory in a non-x86 process, use the `System.Environment.SpecialFolder.ProgramFilesX86` member.</summary>
    CommonProgramFiles,

    /// <summary>The Program Files folder.</summary>
    CommonProgramFilesX86,

    /// <summary>The file system directory that contains the templates that are available to all users.</summary>
    CommonTemplates,

    /// <summary>The file system directory that contains documents that are common to all users.</summary>
    CommonDocuments,

    /// <summary>The file system directory that contains administrative tools for all users of the computer.</summary>
    CommonAdminTools,

    /// <summary>The file system directory that is used to store administrative tools for an individual user. The Microsoft Management Console (MMC) will save customized consoles to this directory, and it will roam with the user.</summary>
    AdminTools,

    /// <summary>The file system directory that serves as a repository for music files common to all users.</summary>
    CommonMusic,

    /// <summary>The file system directory that serves as a repository for image files common to all users.</summary>
    CommonPictures,

    /// <summary>The file system directory that serves as a repository for video files common to all users.</summary>
    CommonVideos,

    /// <summary>The file system directory that contains resource data.</summary>
    Resources,

    /// <summary>The file system directory that contains localized resource data.</summary>
    LocalizedResources,

    /// <summary>This value is recognized in Windows Vista for backward compatibility, but the special folder itself is no longer used.</summary>
    CommonOemLinks,

    /// <summary>The file system directory that acts as a staging area for files waiting to be written to a CD.</summary>
    CDBurning,
  }

  /// <summary>Specifies options to use for getting the path to a special folder.</summary>
  public enum SpecialFolderOption {

    /// <summary>The path to the folder is verified. If the folder exists, the path is returned. If the folder does not exist, an empty string is returned. This is the default behavior.</summary>
    None,

    /// <summary>The path to the folder is returned without verifying whether the path exists. If the folder is located on a network, specifying this option can reduce lag time.</summary>
    DoNotVerify,

    /// <summary>The path to the folder is created if it does not already exist.</summary>
    Create,
  }
}
