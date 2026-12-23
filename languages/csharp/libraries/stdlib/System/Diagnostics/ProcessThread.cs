using System.Diagnostics;

/// <summary>Represents an operating system process thread.</summary>
public class ProcessThread : Component {

  /// <summary>Gets the base priority of the thread.</summary>
  /// <returns>The base priority of the thread, which the operating system computes by combining the process priority class with the priority level of the associated thread.</returns>
  public int BasePriority { get; }

  /// <summary>Gets the current priority of the thread.</summary>
  /// <returns>The current priority of the thread, which may deviate from the base priority based on how the operating system is scheduling the thread. The priority may be temporarily boosted for an active thread.</returns>
  public int CurrentPriority { get; }

  /// <summary>Gets the unique identifier of the thread.</summary>
  /// <returns>The unique identifier associated with a specific thread.</returns>
  public int Id { get; }

  /// <summary>Sets the preferred processor for this thread to run on.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The system could not set the thread to start on the specified processor.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>The preferred processor for the thread, used when the system schedules threads, to determine which processor to run the thread on.</returns>
  public int IdealProcessor { set; }

  /// <summary>Gets or sets a value indicating whether the operating system should temporarily boost the priority of the associated thread whenever the main window of the thread's process receives the focus.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The priority boost information could not be retrieved. -or- The priority boost information could not be set.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>`true` to boost the thread's priority when the user interacts with the process's interface; otherwise, `false`. The default is `false`.</returns>
  public bool PriorityBoostEnabled { get; set; }

  /// <summary>Gets or sets the priority level of the thread.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The thread priority level information could not be retrieved. -or- The thread priority level could not be set.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>One of the `System.Diagnostics.ThreadPriorityLevel` values, specifying a range that bounds the thread's priority.</returns>
  public ThreadPriorityLevel PriorityLevel { get; set; }

  /// <summary>Gets the amount of time that the thread has spent running code inside the operating system core.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The thread time could not be retrieved.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>A `System.TimeSpan` indicating the amount of time that the thread has spent running code inside the operating system core.</returns>
  public TimeSpan PrivilegedProcessorTime { get; }

  /// <summary>Sets the processors on which the associated thread can run.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The processor affinity could not be set.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>An `System.IntPtr` that points to a set of bits, each of which represents a processor that the thread can run on.</returns>
  public IntPtr ProcessorAffinity { set; }

  /// <summary>Gets the memory address of the function that the operating system called that started this thread.</summary>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>The thread's starting address, which points to the application-defined function that the thread executes.</returns>
  public IntPtr StartAddress { get; }

  /// <summary>Gets the time that the operating system started the thread.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The thread time could not be retrieved.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>A `System.DateTime` representing the time that was on the system when the operating system started the thread.</returns>
  public DateTime StartTime { get; }

  /// <summary>Gets the current state of this thread.</summary>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>A `System.Diagnostics.ThreadState` that indicates the thread's execution, for example, running, waiting, or terminated.</returns>
  public ThreadState ThreadState { get; }

  /// <summary>Gets the total amount of time that this thread has spent using the processor.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The thread time could not be retrieved.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>A `System.TimeSpan` that indicates the amount of time that the thread has had control of the processor.</returns>
  public TimeSpan TotalProcessorTime { get; }

  /// <summary>Gets the amount of time that the associated thread has spent running code inside the application.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The thread time could not be retrieved.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>A `System.TimeSpan` indicating the amount of time that the thread has spent running code inside the application, as opposed to inside the operating system core.</returns>
  public TimeSpan UserProcessorTime { get; }

  /// <summary>Gets the reason that the thread is waiting.</summary>
  /// <exception cref="T:System.InvalidOperationException">The thread is not in the wait state.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  /// <returns>A `System.Diagnostics.ThreadWaitReason` representing the reason that the thread is in the wait state.</returns>
  public ThreadWaitReason WaitReason { get; }

  /// <summary>Resets the ideal processor for this thread to indicate that there is no single ideal processor. In other words, so that any processor is ideal.</summary>
  /// <exception cref="T:System.ComponentModel.Win32Exception">The ideal processor could not be reset.</exception>
  /// <exception cref="T:System.NotSupportedException">The process is on a remote computer.</exception>
  public void ResetIdealProcessor();
}
