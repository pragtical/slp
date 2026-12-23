using System.Diagnostics;

/// <summary>Provides access to local and remote processes and enables you to start and stop local system processes.</summary>
public class Process : Component {

  /// <summary>Gets the base priority of the associated process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process has exited. -or- The process has not started, so there is no process ID.</exception>
  /// <returns>The base priority, which is computed from the `System.Diagnostics.Process.PriorityClass` of the associated process.</returns>
  public int BasePriority { get; }

  /// <summary>Gets or sets whether the `System.Diagnostics.Process.Exited` event should be raised when the process terminates.</summary>
  /// <returns>`true` if the `System.Diagnostics.Process.Exited` event should be raised when the associated process is terminated (through either an exit or a call to `System.Diagnostics.Process.Kill`); otherwise, `false`. The default is `false`. Note that even if the value of `System.Diagnostics.Process.EnableRaisingEvents` is `false`, the `System.Diagnostics.Process.Exited` event will be raised by the `System.Diagnostics.Process.HasExited` property accessor, if it determines that the process has exited.</returns>
  public bool EnableRaisingEvents { get; set; }

  /// <summary>Gets the value that the associated process specified when it terminated.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process has not exited. -or- The process `System.Diagnostics.Process.Handle` is not valid.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.ExitCode` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>The code that the associated process specified when it terminated.</returns>
  public int ExitCode { get; }

  /// <summary>Gets the time that the associated process exited.</summary>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.ExitTime` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>A `System.DateTime` that indicates when the associated process was terminated.</returns>
  public DateTime ExitTime { get; }

  /// <summary>Gets the native handle of the associated process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process has not been started or has exited. The `System.Diagnostics.Process.Handle` property cannot be read because there is no process associated with this `System.Diagnostics.Process` instance. -or- The `System.Diagnostics.Process` instance has been attached to a running process but you do not have the necessary permissions to get a handle with full access rights.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.Handle` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>The handle that the operating system assigned to the associated process when the process was started. The system uses this handle to keep track of process attributes.</returns>
  public IntPtr Handle { get; }

  /// <summary>Gets the number of handles opened by the process.</summary>
  /// <returns>The number of operating system handles the process has opened.</returns>
  public int HandleCount { get; }

  /// <summary>Gets a value indicating whether the associated process has been terminated.</summary>
  /// <exception cref="T:System.InvalidOperationException">There is no process associated with the object.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The exit code for the process could not be retrieved.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.HasExited` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>`true` if the operating system process referenced by the `System.Diagnostics.Process` component has terminated; otherwise, `false`.</returns>
  public bool HasExited { get; }

  /// <summary>Gets the unique identifier for the associated process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process's `System.Diagnostics.Process.Id` property has not been set. -or- There is no process associated with this `System.Diagnostics.Process` object.</exception>
  /// <returns>The system-generated unique identifier of the process that is referenced by this `System.Diagnostics.Process` instance.</returns>
  public int Id { get; }

  /// <summary>Gets the name of the computer the associated process is running on.</summary>
  /// <exception cref="T:System.InvalidOperationException">There is no process associated with this `System.Diagnostics.Process` object.</exception>
  /// <returns>The name of the computer that the associated process is running on.</returns>
  public string MachineName { get; }

  /// <summary>Gets the main module for the associated process.</summary>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.MainModule` property for a process that's running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">A 32-bit process is trying to access the modules of a 64-bit process.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` is not available. -or- The process has exited.</exception>
  /// <returns>The `System.Diagnostics.ProcessModule` that was used to start the process, or `null` if no main module was found.</returns>
  public ProcessModule MainModule { get; }

  /// <summary>Gets the window handle of the main window of the associated process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.MainWindowHandle` is not defined because the process has exited.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.MainWindowHandle` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>The system-generated window handle of the main window of the associated process.</returns>
  public IntPtr MainWindowHandle { get; }

  /// <summary>Gets the caption of the main window of the process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.MainWindowTitle` property is not defined because the process has exited.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.MainWindowTitle` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>The main window title of the process.</returns>
  public string MainWindowTitle { get; }

  /// <summary>Gets or sets the maximum allowable working set size, in bytes, for the associated process.</summary>
  /// <exception cref="T:System.ArgumentException">The maximum working set size is invalid. It must be greater than or equal to the minimum working set size.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">Working set information cannot be retrieved from the associated process resource. -or- The process identifier or process handle is zero because the process has not been started.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.MaxWorkingSet` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` is not available. -or- The process has exited.</exception>
  /// <returns>The maximum working set size that is allowed in memory for the process, in bytes.</returns>
  public IntPtr MaxWorkingSet { get; set; }

  /// <summary>Gets or sets the minimum allowable working set size, in bytes, for the associated process.</summary>
  /// <exception cref="T:System.ArgumentException">The minimum working set size is invalid. It must be less than or equal to the maximum working set size.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">Working set information cannot be retrieved from the associated process resource. -or- The process identifier or process handle is zero because the process has not been started.</exception>
  /// <exception cref="T:System.NotSupportedException">You are trying to access the `System.Diagnostics.Process.MinWorkingSet` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` is not available. -or- The process has exited.</exception>
  /// <returns>The minimum working set size that is required in memory for the process, in bytes.</returns>
  public IntPtr MinWorkingSet { get; set; }

  /// <summary>Gets the modules that have been loaded by the associated process.</summary>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.Modules` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` is not available.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">You are attempting to access the `System.Diagnostics.Process.Modules` property for either the system process or the idle process. These processes do not have modules.</exception>
  /// <returns>An array of type `System.Diagnostics.ProcessModule` that represents the modules that have been loaded by the associated process.</returns>
  public ProcessModuleCollection Modules { get; }

  /// <summary>Gets the amount of nonpaged system memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of memory, in bytes, the system has allocated for the associated process that cannot be written to the virtual memory paging file.</returns>
  public int NonpagedSystemMemorySize { get; }

  /// <summary>Gets the amount of nonpaged system memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of system memory, in bytes, allocated for the associated process that cannot be written to the virtual memory paging file.</returns>
  public long NonpagedSystemMemorySize64 { get; }

  /// <summary>Gets the amount of paged memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of memory, in bytes, allocated by the associated process that can be written to the virtual memory paging file.</returns>
  public int PagedMemorySize { get; }

  /// <summary>Gets the amount of paged memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of memory, in bytes, allocated in the virtual memory paging file for the associated process.</returns>
  public long PagedMemorySize64 { get; }

  /// <summary>Gets the amount of pageable system memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of memory, in bytes, the system has allocated for the associated process that can be written to the virtual memory paging file.</returns>
  public int PagedSystemMemorySize { get; }

  /// <summary>Gets the amount of pageable system memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of system memory, in bytes, allocated for the associated process that can be written to the virtual memory paging file.</returns>
  public long PagedSystemMemorySize64 { get; }

  /// <summary>Gets the maximum amount of memory in the virtual memory paging file, in bytes, used by the associated process.</summary>
  /// <returns>The maximum amount of memory, in bytes, allocated by the associated process that could be written to the virtual memory paging file.</returns>
  public int PeakPagedMemorySize { get; }

  /// <summary>Gets the maximum amount of memory in the virtual memory paging file, in bytes, used by the associated process.</summary>
  /// <returns>The maximum amount of memory, in bytes, allocated in the virtual memory paging file for the associated process since it was started.</returns>
  public long PeakPagedMemorySize64 { get; }

  /// <summary>Gets the maximum amount of virtual memory, in bytes, used by the associated process.</summary>
  /// <returns>The maximum amount of virtual memory, in bytes, that the associated process has requested.</returns>
  public int PeakVirtualMemorySize { get; }

  /// <summary>Gets the maximum amount of virtual memory, in bytes, used by the associated process.</summary>
  /// <returns>The maximum amount of virtual memory, in bytes, allocated for the associated process since it was started.</returns>
  public long PeakVirtualMemorySize64 { get; }

  /// <summary>Gets the peak working set size for the associated process, in bytes.</summary>
  /// <returns>The maximum amount of physical memory that the associated process has required all at once, in bytes.</returns>
  public int PeakWorkingSet { get; }

  /// <summary>Gets the maximum amount of physical memory, in bytes, used by the associated process.</summary>
  /// <returns>The maximum amount of physical memory, in bytes, allocated for the associated process since it was started.</returns>
  public long PeakWorkingSet64 { get; }

  /// <summary>Gets or sets a value indicating whether the associated process priority should temporarily be boosted by the operating system when the main window has the focus.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">Priority boost information could not be retrieved from the associated process resource.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The process identifier or process handle is zero. (The process has not been started.)</exception>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.PriorityBoostEnabled` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` is not available.</exception>
  /// <returns>`true` if dynamic boosting of the process priority should take place for a process when it is taken out of the wait state; otherwise, `false`. The default is `false`.</returns>
  public bool PriorityBoostEnabled { get; set; }

  /// <summary>Gets or sets the overall priority category for the associated process.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">Process priority information could not be set or retrieved from the associated process resource. -or- The process identifier or process handle is zero. (The process has not been started.)</exception>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.PriorityClass` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` is not available.</exception>
  /// <exception cref="T:System.ComponentModel.InvalidEnumArgumentException">Priority class cannot be set because it does not use a valid value, as defined in the `System.Diagnostics.ProcessPriorityClass` enumeration.</exception>
  /// <returns>The priority category for the associated process, from which the `System.Diagnostics.Process.BasePriority` of the process is calculated.</returns>
  public ProcessPriorityClass PriorityClass { get; set; }

  /// <summary>Gets the amount of private memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The number of bytes allocated by the associated process that cannot be shared with other processes.</returns>
  public int PrivateMemorySize { get; }

  /// <summary>Gets the amount of private memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of memory, in bytes, allocated for the associated process that cannot be shared with other processes.</returns>
  public long PrivateMemorySize64 { get; }

  /// <summary>Gets the privileged processor time for this process.</summary>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.PrivilegedProcessorTime` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>A `System.TimeSpan` that indicates the amount of time that the process has spent running code inside the operating system core.</returns>
  public TimeSpan PrivilegedProcessorTime { get; }

  /// <summary>Gets the name of the process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process does not have an identifier, or no process is associated with the `System.Diagnostics.Process`. -or- The associated process has exited.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is not on this computer.</exception>
  /// <returns>The name that the system uses to identify the process to the user.</returns>
  public string ProcessName { get; }

  /// <summary>Gets or sets the processors on which the threads in this process can be scheduled to run.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">`System.Diagnostics.Process.ProcessorAffinity` information could not be set or retrieved from the associated process resource. -or- The process identifier or process handle is zero. (The process has not been started.)</exception>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.ProcessorAffinity` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process `System.Diagnostics.Process.Id` was not available. -or- The process has exited.</exception>
  /// <returns>A bitmask representing the processors that the threads in the associated process can run on. The default depends on the number of processors on the computer. The default value is 2 n -1, where n is the number of processors.</returns>
  public IntPtr ProcessorAffinity { get; set; }

  /// <summary>Gets a value indicating whether the user interface of the process is responding.</summary>
  /// <exception cref="T:System.InvalidOperationException">There is no process associated with this `System.Diagnostics.Process` object.</exception>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.Responding` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>`true` if the user interface of the associated process is responding to the system; otherwise, `false`.</returns>
  public bool Responding { get; }

  /// <summary>Gets the native handle to this process.</summary>
  /// <returns>The native handle to this process.</returns>
  public SafeProcessHandle SafeHandle { get; }

  /// <summary>Gets the Terminal Services session identifier for the associated process.</summary>
  /// <exception cref="T:System.NullReferenceException">There is no session associated with this process.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no process associated with this session identifier. -or- The associated process is not on this machine.</exception>
  /// <returns>The Terminal Services session identifier for the associated process.</returns>
  public int SessionId { get; }

  /// <summary>Gets a stream used to read the error output of the application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.StandardError` stream has not been defined for redirection; ensure `System.Diagnostics.ProcessStartInfo.RedirectStandardError` is set to `true` and `System.Diagnostics.ProcessStartInfo.UseShellExecute` is set to `false`. -or- The `System.Diagnostics.Process.StandardError` stream has been opened for asynchronous read operations with `System.Diagnostics.Process.BeginErrorReadLine`.</exception>
  /// <returns>A `System.IO.StreamReader` that can be used to read the standard error stream of the application.</returns>
  public StreamReader StandardError { get; }

  /// <summary>Gets a stream used to write the input of the application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.StandardInput` stream has not been defined because `System.Diagnostics.ProcessStartInfo.RedirectStandardInput` is set to `false`.</exception>
  /// <returns>A `System.IO.StreamWriter` that can be used to write the standard input stream of the application.</returns>
  public StreamWriter StandardInput { get; }

  /// <summary>Gets a stream used to read the textual output of the application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.StandardOutput` stream has not been defined for redirection; ensure `System.Diagnostics.ProcessStartInfo.RedirectStandardOutput` is set to `true` and `System.Diagnostics.ProcessStartInfo.UseShellExecute` is set to `false`. -or- The `System.Diagnostics.Process.StandardOutput` stream has been opened for asynchronous read operations with `System.Diagnostics.Process.BeginOutputReadLine`.</exception>
  /// <returns>A `System.IO.StreamReader` that can be used to read the standard output stream of the application.</returns>
  public StreamReader StandardOutput { get; }

  /// <summary>Gets or sets the properties to pass to the `System.Diagnostics.Process.Start` method of the `System.Diagnostics.Process`.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value that specifies the `System.Diagnostics.Process.StartInfo` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET Core and .NET 5+ only: The `System.Diagnostics.Process.Start` method was not used to start the process.</exception>
  /// <returns>The `System.Diagnostics.ProcessStartInfo` that represents the data with which to start the process. These arguments include the name of the executable file or document used to start the process.</returns>
  public ProcessStartInfo StartInfo { get; set; }

  /// <summary>Gets the time that the associated process was started.</summary>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.StartTime` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process has exited. -or- The process has not been started.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">An error occurred in the call to the Windows function.</exception>
  /// <returns>An object that indicates when the process started. An exception is thrown if the process is not running.</returns>
  public DateTime StartTime { get; }

  /// <summary>Gets or sets the object used to marshal the event handler calls that are issued as a result of a process exit event.</summary>
  /// <returns>The `System.ComponentModel.ISynchronizeInvoke` used to marshal event handler calls that are issued as a result of an `System.Diagnostics.Process.Exited` event on the process.</returns>
  public ISynchronizeInvoke SynchronizingObject { get; set; }

  /// <summary>Gets the set of threads that are running in the associated process.</summary>
  /// <exception cref="T:System.SystemException">The process does not have an `System.Diagnostics.Process.Id`, or no process is associated with the `System.Diagnostics.Process` instance. -or- The associated process has exited.</exception>
  /// <returns>An array of type `System.Diagnostics.ProcessThread` representing the operating system threads currently running in the associated process.</returns>
  public ProcessThreadCollection Threads { get; }

  /// <summary>Gets the total processor time for this process.</summary>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.TotalProcessorTime` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>A `System.TimeSpan` that indicates the amount of time that the associated process has spent utilizing the CPU. This value is the sum of the `System.Diagnostics.Process.UserProcessorTime` and the `System.Diagnostics.Process.PrivilegedProcessorTime`.</returns>
  public TimeSpan TotalProcessorTime { get; }

  /// <summary>Gets the user processor time for this process.</summary>
  /// <exception cref="T:System.NotSupportedException">You are attempting to access the `System.Diagnostics.Process.UserProcessorTime` property for a process that is running on a remote computer. This property is available only for processes that are running on the local computer.</exception>
  /// <returns>A `System.TimeSpan` that indicates the amount of time that the associated process has spent running code inside the application portion of the process (not inside the operating system core).</returns>
  public TimeSpan UserProcessorTime { get; }

  /// <summary>Gets the size of the process's virtual memory, in bytes.</summary>
  /// <returns>The amount of virtual memory, in bytes, that the associated process has requested.</returns>
  public int VirtualMemorySize { get; }

  /// <summary>Gets the amount of the virtual memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of virtual memory, in bytes, allocated for the associated process.</returns>
  public long VirtualMemorySize64 { get; }

  /// <summary>Gets the associated process's physical memory usage, in bytes.</summary>
  /// <returns>The total amount of physical memory the associated process is using, in bytes.</returns>
  public int WorkingSet { get; }

  /// <summary>Gets the amount of physical memory, in bytes, allocated for the associated process.</summary>
  /// <returns>The amount of physical memory, in bytes, allocated for the associated process.</returns>
  public long WorkingSet64 { get; }

  /// <summary>Occurs when an application writes to its redirected `System.Diagnostics.Process.StandardError` stream.</summary>
  public event DataReceivedEventHandler ErrorDataReceived;

  /// <summary>Occurs when a process exits.</summary>
  public event EventHandler Exited;

  /// <summary>Occurs each time an application writes a line to its redirected `System.Diagnostics.Process.StandardOutput` stream.</summary>
  public event DataReceivedEventHandler OutputDataReceived;

  /// <summary>Initializes a new instance of the `System.Diagnostics.Process` class.</summary>
  public Process();

  /// <summary>Begins asynchronous read operations on the redirected `System.Diagnostics.Process.StandardError` stream of the application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.ProcessStartInfo.RedirectStandardError` property is `false`. -or- An asynchronous read operation is already in progress on the `System.Diagnostics.Process.StandardError` stream. -or- The `System.Diagnostics.Process.StandardError` stream has been used by a synchronous read operation.</exception>
  public void BeginErrorReadLine();

  /// <summary>Begins asynchronous read operations on the redirected `System.Diagnostics.Process.StandardOutput` stream of the application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.ProcessStartInfo.RedirectStandardOutput` property is `false`. -or- An asynchronous read operation is already in progress on the `System.Diagnostics.Process.StandardOutput` stream. -or- The `System.Diagnostics.Process.StandardOutput` stream has been used by a synchronous read operation.</exception>
  public void BeginOutputReadLine();

  /// <summary>Cancels the asynchronous read operation on the redirected `System.Diagnostics.Process.StandardError` stream of an application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.StandardError` stream is not enabled for asynchronous read operations.</exception>
  public void CancelErrorRead();

  /// <summary>Cancels the asynchronous read operation on the redirected `System.Diagnostics.Process.StandardOutput` stream of an application.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Diagnostics.Process.StandardOutput` stream is not enabled for asynchronous read operations.</exception>
  public void CancelOutputRead();

  /// <summary>Frees all the resources that are associated with this component.</summary>
  public void Close();

  /// <summary>Closes a process that has a user interface by sending a close message to its main window.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process has already exited. -or- No process is associated with this `System.Diagnostics.Process` object.</exception>
  /// <returns>`true` if the close message was successfully sent; `false` if the associated process does not have a main window or if the main window is disabled (for example if a modal dialog is being shown).</returns>
  public bool CloseMainWindow();

  /// <summary>Puts a `System.Diagnostics.Process` component in state to interact with operating system processes that run in a special mode by enabling the native property `SeDebugPrivilege` on the current thread.</summary>
  public static void EnterDebugMode();

  /// <summary>Gets a new `System.Diagnostics.Process` component and associates it with the currently active process.</summary>
  /// <returns>A new `System.Diagnostics.Process` component associated with the process resource that is running the calling application.</returns>
  public static Process GetCurrentProcess();

  /// <summary>Returns a new `System.Diagnostics.Process` component, given the identifier of a process on the local computer.</summary>
  /// <param name="processId">The system-unique identifier of a process resource.</param>
  /// <exception cref="T:System.ArgumentException">The process specified by the `processId` parameter is not running. The identifier might be expired.</exception>
  /// <returns>A `System.Diagnostics.Process` component that is associated with the local process resource identified by the `processId` parameter.</returns>
  public static Process GetProcessById(int processId);

  /// <summary>Returns a new `System.Diagnostics.Process` component, given a process identifier and the name of a computer on the network.</summary>
  /// <param name="processId">The system-unique identifier of a process resource.</param>
  /// <param name="machineName">The name of a computer on the network.</param>
  /// <exception cref="T:System.ArgumentException">The process specified by the `processId` parameter is not running. The identifier might be expired. -or- The `machineName` parameter syntax is invalid. The name might have length zero (0).</exception>
  /// <exception cref="T:System.ArgumentNullException">The `machineName` parameter is `null`.</exception>
  /// <returns>A `System.Diagnostics.Process` component that is associated with a remote process resource identified by the `processId` parameter.</returns>
  public static Process GetProcessById(int processId, string machineName);

  /// <summary>Creates a new `System.Diagnostics.Process` component for each process resource on the local computer.</summary>
  /// <returns>An array of type `System.Diagnostics.Process` that represents all the process resources running on the local computer.</returns>
  public static Process[] GetProcesses();

  /// <summary>Creates a new `System.Diagnostics.Process` component for each process resource on the specified computer.</summary>
  /// <param name="machineName">The computer from which to read the list of processes.</param>
  /// <exception cref="T:System.ArgumentException">The `machineName` parameter syntax is invalid. It might have length zero (0).</exception>
  /// <exception cref="T:System.ArgumentNullException">The `machineName` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The operating system platform does not support this operation on remote computers.</exception>
  /// <exception cref="T:System.InvalidOperationException">There are problems accessing the performance counter APIs used to get process information. This exception is specific to Windows NT, Windows 2000, and Windows XP.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">A problem occurred accessing an underlying system API.</exception>
  /// <returns>An array of type `System.Diagnostics.Process` that represents all the process resources running on the specified computer.</returns>
  public static Process[] GetProcesses(string machineName);

  /// <summary>Creates an array of new `System.Diagnostics.Process` components and associates them with all the process resources on the local computer that share the specified process name.</summary>
  /// <param name="processName">The friendly name of the process.</param>
  /// <exception cref="T:System.InvalidOperationException">There are problems accessing the performance counter APIs used to get process information. This exception is specific to Windows NT, Windows 2000, and Windows XP.</exception>
  /// <returns>An array of type `System.Diagnostics.Process` that represents the process resources running the specified application or file.</returns>
  public static Process[] GetProcessesByName(string processName);

  /// <summary>Creates an array of new `System.Diagnostics.Process` components and associates them with all the process resources on a remote computer that share the specified process name.</summary>
  /// <param name="processName">The friendly name of the process.</param>
  /// <param name="machineName">The name of a computer on the network.</param>
  /// <exception cref="T:System.ArgumentException">The `machineName` parameter syntax is invalid. It might have length zero (0).</exception>
  /// <exception cref="T:System.ArgumentNullException">The `machineName` parameter is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">The operating system platform does not support this operation on remote computers.</exception>
  /// <exception cref="T:System.InvalidOperationException">The attempt to connect to `machineName` has failed. -or- There are problems accessing the performance counter APIs used to get process information. This exception is specific to Windows NT, Windows 2000, and Windows XP.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">A problem occurred accessing an underlying system API.</exception>
  /// <returns>An array of type `System.Diagnostics.Process` that represents the process resources running the specified application or file.</returns>
  public static Process[] GetProcessesByName(string processName, string machineName);

  /// <summary>Immediately stops the associated process.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The associated process could not be terminated.</exception>
  /// <exception cref="T:System.NotSupportedException">You are attempting to call `System.Diagnostics.Process.Kill` for a process that is running on a remote computer. The method is available only for processes running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">There is no process associated with this `System.Diagnostics.Process` object.</exception>
  public void Kill();

  /// <summary>Immediately stops the associated process, and optionally its child/descendent processes.</summary>
  /// <param name="entireProcessTree">`true` to kill the associated process and its descendants; `false` to kill only the associated process.</param>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The associated process could not be terminated. -or- The process is terminating.</exception>
  /// <exception cref="T:System.NotSupportedException">You are attempting to call `System.Diagnostics.Process.Kill` for a process that is running on a remote computer. The method is available only for processes running on the local computer.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET Framework and .NET Core 3.0 and earlier versions only: The process has already exited. -or- There is no process associated with this `System.Diagnostics.Process` object. -or- The calling process is a member of the associated process's descendant tree.</exception>
  /// <exception cref="T:System.AggregateException">Not all processes in the associated process's descendant tree could be terminated.</exception>
  public void Kill(bool entireProcessTree);

  /// <summary>Takes a `System.Diagnostics.Process` component out of the state that lets it interact with operating system processes that run in a special mode.</summary>
  public static void LeaveDebugMode();

  /// <summary>Call `ReadAllBytes(timeout)` to obtain a `ValueTuple&lt;byte[],byte[]&gt;` value.</summary>
  public ValueTuple<byte[],byte[]> ReadAllBytes(Nullable<TimeSpan> timeout = default);

  /// <summary>Call `ReadAllBytesAsync(cancellationToken)` to obtain a `Task&lt;ValueTuple&lt;byte[],byte[]&gt;&gt;` value.</summary>
  public Task<ValueTuple<byte[],byte[]>> ReadAllBytesAsync(CancellationToken cancellationToken = default);

  /// <summary>Call `ReadAllLines(timeout)` to obtain a `IEnumerable&lt;ProcessOutputLine&gt;` value.</summary>
  public IEnumerable<ProcessOutputLine> ReadAllLines(Nullable<TimeSpan> timeout = default);

  /// <summary>Call `ReadAllLinesAsync(cancellationToken)` to obtain a `IAsyncEnumerable&lt;ProcessOutputLine&gt;` value.</summary>
  public IAsyncEnumerable<ProcessOutputLine> ReadAllLinesAsync(CancellationToken cancellationToken = default);

  /// <summary>Call `ReadAllText(timeout)` to obtain a `ValueTuple&lt;string,string&gt;` value.</summary>
  public ValueTuple<string,string> ReadAllText(Nullable<TimeSpan> timeout = default);

  /// <summary>Call `ReadAllTextAsync(cancellationToken)` to obtain a `Task&lt;ValueTuple&lt;string,string&gt;&gt;` value.</summary>
  public Task<ValueTuple<string,string>> ReadAllTextAsync(CancellationToken cancellationToken = default);

  /// <summary>Discards any information about the associated process that has been cached inside the process component.</summary>
  public void Refresh();

  /// <summary>Call `Process.Run(startInfo, timeout)` to obtain a `ProcessExitStatus` value.</summary>
  public static ProcessExitStatus Run(ProcessStartInfo startInfo, Nullable<TimeSpan> timeout = default);

  /// <summary>Call `Process.Run(fileName, arguments, silent, timeout)` to obtain a `ProcessExitStatus` value.</summary>
  public static ProcessExitStatus Run(string fileName, IEnumerable<string> arguments = default, bool silent = false, Nullable<TimeSpan> timeout = default);

  /// <summary>Call `Process.RunAndCaptureText(startInfo, timeout)` to obtain a `ProcessTextOutput` value.</summary>
  public static ProcessTextOutput RunAndCaptureText(ProcessStartInfo startInfo, Nullable<TimeSpan> timeout = default);

  /// <summary>Call `Process.RunAndCaptureText(fileName, arguments, timeout)` to obtain a `ProcessTextOutput` value.</summary>
  public static ProcessTextOutput RunAndCaptureText(string fileName, IEnumerable<string> arguments = default, Nullable<TimeSpan> timeout = default);

  /// <summary>Call `Process.RunAndCaptureTextAsync(startInfo, cancellationToken)` to obtain a `Task&lt;ProcessTextOutput&gt;` value.</summary>
  public static Task<ProcessTextOutput> RunAndCaptureTextAsync(ProcessStartInfo startInfo, CancellationToken cancellationToken = default);

  /// <summary>Call `Process.RunAndCaptureTextAsync(fileName, arguments, cancellationToken)` to obtain a `Task&lt;ProcessTextOutput&gt;` value.</summary>
  public static Task<ProcessTextOutput> RunAndCaptureTextAsync(string fileName, IEnumerable<string> arguments = default, CancellationToken cancellationToken = default);

  /// <summary>Call `Process.RunAsync(startInfo, cancellationToken)` to obtain a `Task&lt;ProcessExitStatus&gt;` value.</summary>
  public static Task<ProcessExitStatus> RunAsync(ProcessStartInfo startInfo, CancellationToken cancellationToken = default);

  /// <summary>Call `Process.RunAsync(fileName, arguments, silent, cancellationToken)` to obtain a `Task&lt;ProcessExitStatus&gt;` value.</summary>
  public static Task<ProcessExitStatus> RunAsync(string fileName, IEnumerable<string> arguments = default, bool silent = false, CancellationToken cancellationToken = default);

  /// <summary>Starts (or reuses) the process resource that is specified by the `System.Diagnostics.Process.StartInfo` property of this `System.Diagnostics.Process` component and associates it with the component.</summary>
  /// <exception cref="T:System.InvalidOperationException">No file name was specified in the `System.Diagnostics.Process` component's `System.Diagnostics.Process.StartInfo`. -or- The `System.Diagnostics.ProcessStartInfo.UseShellExecute` member of the `System.Diagnostics.Process.StartInfo` property is `true` while `System.Diagnostics.ProcessStartInfo.RedirectStandardInput`, `System.Diagnostics.ProcessStartInfo.RedirectStandardOutput`, or `System.Diagnostics.ProcessStartInfo.RedirectStandardError` is `true`.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">There was an error in opening the associated file.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The process object has already been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Method not supported on operating systems without shell support such as Nano Server (.NET Core only).</exception>
  /// <returns>`true` if a process resource is started; `false` if no new process resource is started (for example, if an existing process is reused).</returns>
  public bool Start();

  /// <summary>Starts the process resource that is specified by the parameter containing process start information (for example, the file name of the process to start) and associates the resource with a new `System.Diagnostics.Process` component.</summary>
  /// <param name="startInfo">The `System.Diagnostics.ProcessStartInfo` that contains the information that is used to start the process, including the file name and any command-line arguments.</param>
  /// <exception cref="T:System.InvalidOperationException">No file name was specified in the `startInfo` parameter's `System.Diagnostics.ProcessStartInfo.FileName` property. -or- The `System.Diagnostics.ProcessStartInfo.UseShellExecute` property of the `startInfo` parameter is `true` and the `System.Diagnostics.ProcessStartInfo.RedirectStandardInput`, `System.Diagnostics.ProcessStartInfo.RedirectStandardOutput`, or `System.Diagnostics.ProcessStartInfo.RedirectStandardError` property is also `true`. -or- The `System.Diagnostics.ProcessStartInfo.UseShellExecute` property of the `startInfo` parameter is `true` and the `System.Diagnostics.ProcessStartInfo.UserName` property is not `null` or empty or the `System.Diagnostics.ProcessStartInfo.Password` property is not `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `startInfo` parameter is `null`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The process object has already been disposed.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">An error occurred when opening the associated file. -or- The file specified in the `startInfo` parameter's `System.Diagnostics.ProcessStartInfo.FileName` property could not be found. -or- The sum of the length of the arguments and the length of the full path to the process exceeds 2080. The error message associated with this exception can be one of the following: "The data area passed to a system call is too small." or "Access is denied."</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Method not supported on operating systems without shell support such as Nano Server (.NET Core only).</exception>
  /// <returns>A new `System.Diagnostics.Process` that is associated with the process resource, or `null` if no process resource is started. Note that a new process that's started alongside already running instances of the same process will be independent from the others. In addition, Start may return a non-null Process with its `System.Diagnostics.Process.HasExited` property already set to `true`. In this case, the started process may have activated an existing instance of itself and then exited.</returns>
  public static Process Start(ProcessStartInfo startInfo);

  /// <summary>Starts a process resource by specifying the name of a document or application file and associates the resource with a new `System.Diagnostics.Process` component.</summary>
  /// <param name="fileName">The name of a document or application file to run in the process.</param>
  /// <exception cref="T:System.ComponentModel.Win32Exception">An error occurred when opening the associated file. -or- The file specified in the `fileName` could not be found.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The process object has already been disposed.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The PATH environment variable has a string containing quotes.</exception>
  /// <returns>A new `System.Diagnostics.Process` that is associated with the process resource, or `null` if no process resource is started. Note that a new process that's started alongside already running instances of the same process will be independent from the others. In addition, Start may return a non-null Process with its `System.Diagnostics.Process.HasExited` property already set to `true`. In this case, the started process may have activated an existing instance of itself and then exited.</returns>
  public static Process Start(string fileName);

  /// <summary>Starts a process resource by specifying the name of an application and a set of command-line arguments, and associates the resource with a new `System.Diagnostics.Process` component.</summary>
  /// <param name="fileName">The name of an application file to run in the process.</param>
  /// <param name="arguments">Command-line arguments to pass when starting the process.</param>
  /// <exception cref="T:System.InvalidOperationException">The `fileName` or `arguments` parameter is `null`.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">An error occurred when opening the associated file. -or- The file specified in the `fileName` could not be found. -or- The sum of the length of the arguments and the length of the full path to the process exceeds 2080. The error message associated with this exception can be one of the following: "The data area passed to a system call is too small." or "Access is denied."</exception>
  /// <exception cref="T:System.ObjectDisposedException">The process object has already been disposed.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The PATH environment variable has a string containing quotes.</exception>
  /// <returns>A new `System.Diagnostics.Process` that is associated with the process resource, or `null` if no process resource is started. Note that a new process that's started alongside already running instances of the same process will be independent from the others. In addition, Start may return a non-null Process with its `System.Diagnostics.Process.HasExited` property already set to `true`. In this case, the started process may have activated an existing instance of itself and then exited.</returns>
  public static Process Start(string fileName, string arguments);

  /// <summary>Starts a process resource by specifying the name of an application and a set of command line arguments.</summary>
  /// <param name="fileName">The name of a document or application file to run in the process.</param>
  /// <param name="arguments">The command-line arguments to pass when starting the process.</param>
  /// <returns>A new `System.Diagnostics.Process` that is associated with the process resource, or `null` if no process resource is started.</returns>
  public static Process Start(string fileName, IEnumerable<string> arguments);

  /// <summary>Starts a process resource by specifying the name of an application, a user name, a password, and a domain and associates the resource with a new `System.Diagnostics.Process` component.</summary>
  /// <param name="fileName">The name of an application file to run in the process.</param>
  /// <param name="userName">The user name to use when starting the process.</param>
  /// <param name="password">A `System.Security.SecureString` that contains the password to use when starting the process.</param>
  /// <param name="domain">The domain to use when starting the process.</param>
  /// <exception cref="T:System.InvalidOperationException">No file name was specified.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">There was an error in opening the associated file. -or- The file specified in the `fileName` could not be found.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The process object has already been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">This member is not supported on Linux or macOS (.NET Core only).</exception>
  /// <returns>A new `System.Diagnostics.Process` that is associated with the process resource, or `null` if no process resource is started. Note that a new process that's started alongside already running instances of the same process will be independent from the others. In addition, Start may return a non-null Process with its `System.Diagnostics.Process.HasExited` property already set to `true`. In this case, the started process may have activated an existing instance of itself and then exited.</returns>
  public static Process Start(string fileName, string userName, SecureString password, string domain);

  /// <summary>Starts a process resource by specifying the name of an application, a set of command-line arguments, a user name, a password, and a domain and associates the resource with a new `System.Diagnostics.Process` component.</summary>
  /// <param name="fileName">The name of an application file to run in the process.</param>
  /// <param name="arguments">Command-line arguments to pass when starting the process.</param>
  /// <param name="userName">The user name to use when starting the process.</param>
  /// <param name="password">A `System.Security.SecureString` that contains the password to use when starting the process.</param>
  /// <param name="domain">The domain to use when starting the process.</param>
  /// <exception cref="T:System.InvalidOperationException">No file name was specified.</exception>
  /// <exception cref="T:System.ComponentModel.Win32Exception">An error occurred when opening the associated file. -or- The file specified in the `fileName` could not be found. -or- The sum of the length of the arguments and the length of the full path to the associated file exceeds 2080. The error message associated with this exception can be one of the following: "The data area passed to a system call is too small." or "Access is denied."</exception>
  /// <exception cref="T:System.ObjectDisposedException">The process object has already been disposed.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">This member is not supported on Linux or macOS (.NET Core only).</exception>
  /// <returns>A new `System.Diagnostics.Process` that is associated with the process resource, or `null` if no process resource is started. Note that a new process that's started alongside already running instances of the same process will be independent from the others. In addition, Start may return a non-null Process with its `System.Diagnostics.Process.HasExited` property already set to `true`. In this case, the started process may have activated an existing instance of itself and then exited.</returns>
  public static Process Start(string fileName, string arguments, string userName, SecureString password, string domain);

  /// <summary>Call `Process.StartAndForget(startInfo)` to obtain a `int` value.</summary>
  public static int StartAndForget(ProcessStartInfo startInfo);

  /// <summary>Call `Process.StartAndForget(fileName, arguments)` to obtain a `int` value.</summary>
  public static int StartAndForget(string fileName, IEnumerable<string> arguments = default);

  /// <summary>Formats the process's name as a string, combined with the parent component type, if applicable.</summary>
  /// <returns>The `System.Diagnostics.Process.ProcessName`, combined with the base component's `System.Object.ToString` return value.</returns>
  public string ToString();

  /// <summary>Call `Process.TryGetProcessById(processId, process)` to obtain a `bool` value.</summary>
  public static bool TryGetProcessById(int processId, out Process process);

  /// <summary>Call `Signal(signal)` to obtain a `bool` value.</summary>
  public bool Signal(PosixSignal signal);

  /// <summary>Call `TryWaitForExitStatus(timeout, exitStatus)` to obtain a `bool` value.</summary>
  public bool TryWaitForExitStatus(TimeSpan timeout, out ProcessExitStatus exitStatus);

  /// <summary>Instructs the `System.Diagnostics.Process` component to wait indefinitely for the associated process to exit.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The wait setting could not be accessed.</exception>
  /// <exception cref="T:System.SystemException">No process `System.Diagnostics.Process.Id` has been set, and a `System.Diagnostics.Process.Handle` from which the `System.Diagnostics.Process.Id` property can be determined does not exist. -or- There is no process associated with this `System.Diagnostics.Process` object. -or- You are attempting to call `System.Diagnostics.Process.WaitForExit` for a process that is running on a remote computer. This method is available only for processes that are running on the local computer.</exception>
  public void WaitForExit();

  /// <summary>Instructs the `System.Diagnostics.Process` component to wait the specified number of milliseconds for the associated process to exit.</summary>
  /// <param name="milliseconds">The amount of time, in milliseconds, to wait for the associated process to exit. A value of 0 specifies an immediate return, and a value of -1 specifies an infinite wait.</param>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The wait setting could not be accessed.</exception>
  /// <exception cref="T:System.SystemException">No process `System.Diagnostics.Process.Id` has been set, and a `System.Diagnostics.Process.Handle` from which the `System.Diagnostics.Process.Id` property can be determined does not exist. -or- There is no process associated with this `System.Diagnostics.Process` object. -or- You are attempting to call `System.Diagnostics.Process.WaitForExit(System.Int32)` for a process that is running on a remote computer. This method is available only for processes that are running on the local computer.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`milliseconds` is a negative number other than -1, which represents an infinite time-out.</exception>
  /// <returns>`true` if the associated process has exited; otherwise, `false`.</returns>
  public bool WaitForExit(int milliseconds);

  /// <summary>Instructs the Process component to wait the specified amount of time for the associated process to exit.</summary>
  /// <param name="timeout">The amount of time to wait for the associated process to exit.</param>
  /// <returns>`true` if the associated process has exited; otherwise, `false`.</returns>
  public bool WaitForExit(TimeSpan timeout);

  /// <summary>Instructs the process component to wait for the associated process to exit, or for the `cancellationToken` to be cancelled.</summary>
  /// <param name="cancellationToken">An optional token to cancel the asynchronous operation.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that will complete when the process has exited, cancellation has been requested, or an error occurs.</returns>
  public Task WaitForExitAsync(CancellationToken cancellationToken = default);

  /// <summary>Call `WaitForExitStatus()` to obtain a `ProcessExitStatus` value.</summary>
  public ProcessExitStatus WaitForExitStatus();

  /// <summary>Call `WaitForExitStatusAsync(cancellationToken)` to obtain a `Task&lt;ProcessExitStatus&gt;` value.</summary>
  public Task<ProcessExitStatus> WaitForExitStatusAsync(CancellationToken cancellationToken = default);

  /// <summary>Causes the `System.Diagnostics.Process` component to wait indefinitely for the associated process to enter an idle state. This overload applies only to processes with a user interface and, therefore, a message loop.</summary>
  /// <exception cref="T:System.InvalidOperationException">The process does not have a graphical interface. -or- An unknown error occurred. The process failed to enter an idle state. -or- The process has already exited. -or- No process is associated with this `System.Diagnostics.Process` object.</exception>
  /// <returns>`true` if the associated process has reached an idle state.</returns>
  public bool WaitForInputIdle();

  /// <summary>Causes the `System.Diagnostics.Process` component to wait the specified number of milliseconds for the associated process to enter an idle state. This overload applies only to processes with a user interface and, therefore, a message loop.</summary>
  /// <param name="milliseconds">A value of 1 to `System.Int32.MaxValue` that specifies the amount of time, in milliseconds, to wait for the associated process to become idle. A value of 0 specifies an immediate return, and a value of -1 specifies an infinite wait.</param>
  /// <exception cref="T:System.InvalidOperationException">The process does not have a graphical interface. -or- An unknown error occurred. The process failed to enter an idle state. -or- The process has already exited. -or- No process is associated with this `System.Diagnostics.Process` object.</exception>
  /// <returns>`true` if the associated process has reached an idle state; otherwise, `false`.</returns>
  public bool WaitForInputIdle(int milliseconds);

  /// <summary>Causes the `System.Diagnostics.Process` component to wait the specified `timeout` for the associated process to enter an idle state. This overload applies only to processes with a user interface and, therefore, a message loop.</summary>
  /// <param name="timeout">The amount of time, in milliseconds, to wait for the associated process to become idle.</param>
  /// <exception cref="T:System.InvalidOperationException">The process does not have a graphical interface. -or- An unknown error occurred. The process failed to enter an idle state. -or- The process has already exited. -or- No process is associated with this `System.Diagnostics.Process` object.</exception>
  /// <returns>`true` if the associated process has reached an idle state; otherwise, `false`.</returns>
  public bool WaitForInputIdle(TimeSpan timeout);
}
