using System.Diagnostics;

/// <summary>Specifies a set of values that are used when you start a process.</summary>
public class ProcessStartInfo {

  /// <summary>Gets a collection of command-line arguments to use when starting the application. Strings added to the list don't need to be previously escaped.</summary>
  /// <returns>A collection of command-line arguments.</returns>
  public Collection<string> ArgumentList { get; }

  /// <summary>Gets or sets the set of command-line arguments to use when starting the application.</summary>
  /// <returns>A single string containing the arguments to pass to the target application specified in the `System.Diagnostics.ProcessStartInfo.FileName` property. The default is an empty string ("").</returns>
  public string Arguments { get; set; }

  /// <summary>Gets or sets a value indicating whether to start the process in a new process group.</summary>
  /// <returns>`true` if the process starts in a new process group; otherwise, `false`. The default is `false`.</returns>
  public bool CreateNewProcessGroup { get; set; }

  /// <summary>Gets or sets a value indicating whether to start the process in a new window.</summary>
  /// <returns>`true` if the process should be started without creating a new window to contain it; otherwise, `false`. The default is `false`.</returns>
  public bool CreateNoWindow { get; set; }

  /// <summary>Gets or sets a value that identifies the domain to use when starting the process. If this value is `null`, the `System.Diagnostics.ProcessStartInfo.UserName` property must be specified in UPN format.</summary>
  /// <returns>The Active Directory domain to use when starting the process. If this value is `null`, the `System.Diagnostics.ProcessStartInfo.UserName` property must be specified in UPN format.</returns>
  public string Domain { get; set; }

  /// <summary>Gets the environment variables that apply to this process and its child processes.</summary>
  /// <returns>A generic dictionary containing the environment variables that apply to this process and its child processes.</returns>
  public IDictionary<string,string> Environment { get; }

  /// <summary>Gets search paths for files, directories for temporary files, application-specific options, and other similar information.</summary>
  /// <returns>A string dictionary that provides environment variables that apply to this process and child processes.</returns>
  public StringDictionary EnvironmentVariables { get; }

  /// <summary>Gets or sets a value indicating whether an error dialog box is displayed to the user if the process cannot be started.</summary>
  /// <returns>`true` if an error dialog box should be displayed on the screen if the process cannot be started; otherwise, `false`. The default is `false`.</returns>
  public bool ErrorDialog { get; set; }

  /// <summary>Gets or sets the window handle to use when an error dialog box is shown for a process that cannot be started.</summary>
  /// <returns>A pointer to the handle of the error dialog box that results from a process start failure.</returns>
  public IntPtr ErrorDialogParentHandle { get; set; }

  /// <summary>Gets or sets the application or document to start.</summary>
  /// <returns>The name of the application to start, or the name of a document of a file type that is associated with an application and that has a default open action available to it. The default is an empty string ("").</returns>
  public string FileName { get; set; }

  /// <summary>Access the `IList&lt;SafeHandle&gt;` property `ProcessStartInfo.InheritedHandles`.</summary>
  public IList<SafeHandle> InheritedHandles { get; set; }

  /// <summary>Access the `bool` property `ProcessStartInfo.KillOnParentExit`.</summary>
  public bool KillOnParentExit { get; set; }

  /// <summary>Gets or sets a value that indicates whether the Windows user profile is to be loaded from the registry.</summary>
  /// <returns>`true` if the Windows user profile should be loaded; otherwise, `false`. The default is `false`.</returns>
  public bool LoadUserProfile { get; set; }

  /// <summary>Gets or sets a secure string that contains the user password to use when starting the process.</summary>
  /// <returns>The user password to use when starting the process.</returns>
  public SecureString Password { get; set; }

  /// <summary>Gets or sets the user password in clear text to use when starting the process.</summary>
  /// <returns>The user password in clear text.</returns>
  public string PasswordInClearText { get; set; }

  /// <summary>Gets or sets a value that indicates whether the error output of an application is written to the `System.Diagnostics.Process.StandardError` stream.</summary>
  /// <returns>`true` if error output should be written to `System.Diagnostics.Process.StandardError`; otherwise, `false`. The default is `false`.</returns>
  public bool RedirectStandardError { get; set; }

  /// <summary>Gets or sets a value indicating whether the input for an application is read from the `System.Diagnostics.Process.StandardInput` stream.</summary>
  /// <returns>`true` if input should be read from `System.Diagnostics.Process.StandardInput`; otherwise, `false`. The default is `false`.</returns>
  public bool RedirectStandardInput { get; set; }

  /// <summary>Gets or sets a value that indicates whether the textual output of an application is written to the `System.Diagnostics.Process.StandardOutput` stream.</summary>
  /// <returns>`true` if output should be written to `System.Diagnostics.Process.StandardOutput`; otherwise, `false`. The default is `false`.</returns>
  public bool RedirectStandardOutput { get; set; }

  /// <summary>Gets or sets the preferred encoding for error output.</summary>
  /// <returns>An object that represents the preferred encoding for error output. The default is `null`.</returns>
  public Encoding StandardErrorEncoding { get; set; }

  /// <summary>Access the `SafeFileHandle` property `ProcessStartInfo.StandardErrorHandle`.</summary>
  public SafeFileHandle StandardErrorHandle { get; set; }

  /// <summary>Gets or sets the preferred encoding for standard input.</summary>
  /// <returns>An object that represents the preferred encoding for standard input. The default is `null`.</returns>
  public Encoding StandardInputEncoding { get; set; }

  /// <summary>Access the `SafeFileHandle` property `ProcessStartInfo.StandardInputHandle`.</summary>
  public SafeFileHandle StandardInputHandle { get; set; }

  /// <summary>Gets or sets the preferred encoding for standard output.</summary>
  /// <returns>An object that represents the preferred encoding for standard output. The default is `null`.</returns>
  public Encoding StandardOutputEncoding { get; set; }

  /// <summary>Access the `SafeFileHandle` property `ProcessStartInfo.StandardOutputHandle`.</summary>
  public SafeFileHandle StandardOutputHandle { get; set; }

  /// <summary>Access the `bool` property `ProcessStartInfo.StartDetached`.</summary>
  public bool StartDetached { get; set; }

  /// <summary>Access the `bool` property `ProcessStartInfo.StartSuspended`.</summary>
  public bool StartSuspended { get; set; }

  /// <summary>Gets or sets a value that indicates whether the user credentials are only used for network resources.</summary>
  /// <returns>`true` if the user credentials are only used for network resources; otherwise, `false`.</returns>
  public bool UseCredentialsForNetworkingOnly { get; set; }

  /// <summary>Gets or sets the user name to use when starting the process. If you use the UPN format, `user@DNS_domain_name`, the `System.Diagnostics.ProcessStartInfo.Domain` property must be `null`.</summary>
  /// <returns>The user name to use when starting the process.</returns>
  public string UserName { get; set; }

  /// <summary>Gets or sets a value indicating whether to use the operating system shell to start the process.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">An attempt to set the value to `true` on Universal Windows Platform (UWP) apps occurs.</exception>
  /// <returns>`true` if the shell should be used when starting the process; `false` if the process should be created directly from the executable file. The default is `true` on .NET Framework apps and `false` on .NET Core apps.</returns>
  public bool UseShellExecute { get; set; }

  /// <summary>Gets or sets the verb to use when opening the application or document specified by the `System.Diagnostics.ProcessStartInfo.FileName` property.</summary>
  /// <returns>The action to take with the file that the process opens. The default is an empty string (""), which signifies no action.</returns>
  public string Verb { get; set; }

  /// <summary>Gets the set of verbs associated with the type of file specified by the `System.Diagnostics.ProcessStartInfo.FileName` property.</summary>
  /// <returns>The actions that the system can apply to the file indicated by the `System.Diagnostics.ProcessStartInfo.FileName` property.</returns>
  public string[] Verbs { get; }

  /// <summary>Gets or sets the window state to use when the process is started.</summary>
  /// <exception cref="T:System.ComponentModel.InvalidEnumArgumentException">The window style is not one of the `System.Diagnostics.ProcessWindowStyle` enumeration members.</exception>
  /// <returns>One of the enumeration values that indicates whether the process is started in a window that is maximized, minimized, normal (neither maximized nor minimized), or not visible. The default is `Normal`.</returns>
  public ProcessWindowStyle WindowStyle { get; set; }

  /// <summary>When the `System.Diagnostics.ProcessStartInfo.UseShellExecute` property is `false`, gets or sets the working directory for the process to be started. When `System.Diagnostics.ProcessStartInfo.UseShellExecute` is `true`, gets or sets the directory that contains the process to be started.</summary>
  /// <returns>When `System.Diagnostics.ProcessStartInfo.UseShellExecute` is `true`, the fully qualified name of the directory that contains the process to be started. When the `System.Diagnostics.ProcessStartInfo.UseShellExecute` property is `false`, the working directory for the process to be started. The default is an empty string ("").</returns>
  public string WorkingDirectory { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.ProcessStartInfo` class without specifying a file name with which to start the process.</summary>
  public ProcessStartInfo();

  /// <summary>Initializes a new instance of the `System.Diagnostics.ProcessStartInfo` class and specifies a file name such as an application or document with which to start the process.</summary>
  /// <param name="fileName">An application or document with which to start a process.</param>
  public ProcessStartInfo(string fileName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.ProcessStartInfo` class, specifies an application file name with which to start the process, and specifies a set of command-line arguments to pass to the application.</summary>
  /// <param name="fileName">An application with which to start a process.</param>
  /// <param name="arguments">Command-line arguments to pass to the application when the process starts.</param>
  public ProcessStartInfo(string fileName, string arguments);

  /// <summary>Initializes a new instance of the `System.Diagnostics.ProcessStartInfo` class and specifies the name of the application to start and a set of command-line arguments to pass to the application.</summary>
  public ProcessStartInfo(string fileName, IEnumerable<string> arguments);
}
