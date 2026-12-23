using System.Threading;

/// <summary>Creates and controls a thread, sets its priority, and gets its status.</summary>
public class Thread : CriticalFinalizerObject {

  /// <summary>Gets or sets the apartment state of this thread.</summary>
  /// <exception cref="T:System.ArgumentException">An attempt is made to set this property to a state that is not a valid apartment state (a state other than single-threaded apartment (`STA`) or multithreaded apartment (`MTA`)).</exception>
  /// <returns>One of the `System.Threading.ApartmentState` values. The initial value is `Unknown`.</returns>
  public ApartmentState ApartmentState { get; set; }

  /// <summary>Gets or sets the culture for the current thread.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is set to `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET Core and .NET 5+ only: Reading or writing the culture of a thread from another thread is not supported.</exception>
  /// <returns>An object that represents the culture for the current thread.</returns>
  public CultureInfo CurrentCulture { get; set; }

  /// <summary>Gets or sets the thread's current principal (for role-based security).</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the permission required to set the principal.</exception>
  /// <returns>An `System.Security.Principal.IPrincipal` value representing the security context.</returns>
  public static IPrincipal CurrentPrincipal { get; set; }

  /// <summary>Gets the currently running thread.</summary>
  /// <returns>A `System.Threading.Thread` that is the representation of the currently running thread.</returns>
  public static Thread CurrentThread { get; }

  /// <summary>Gets or sets the current culture used by the Resource Manager to look up culture-specific resources at run time.</summary>
  /// <exception cref="T:System.ArgumentNullException">The property is set to `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The property is set to a culture name that cannot be used to locate a resource file. Resource filenames must include only letters, numbers, hyphens or underscores.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET Core and .NET 5+ only: Reading or writing the culture of a thread from another thread is not supported.</exception>
  /// <returns>An object that represents the current culture.</returns>
  public CultureInfo CurrentUICulture { get; set; }

  /// <summary>Gets an `System.Threading.ExecutionContext` object that contains information about the various contexts of the current thread.</summary>
  /// <returns>An `System.Threading.ExecutionContext` object that consolidates context information for the current thread.</returns>
  public ExecutionContext ExecutionContext { get; }

  /// <summary>Gets a value indicating the execution status of the current thread.</summary>
  /// <returns>`true` if this thread has been started and has not terminated normally or aborted; otherwise, `false`.</returns>
  public bool IsAlive { get; }

  /// <summary>Gets or sets a value indicating whether or not a thread is a background thread.</summary>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread is dead.</exception>
  /// <returns>`true` if this thread is or is to become a background thread; otherwise, `false`.</returns>
  public bool IsBackground { get; set; }

  /// <summary>Gets a value indicating whether or not a thread belongs to the managed thread pool.</summary>
  /// <returns>`true` if this thread belongs to the managed thread pool; otherwise, `false`.</returns>
  public bool IsThreadPoolThread { get; }

  /// <summary>Gets a unique identifier for the current managed thread.</summary>
  /// <returns>An integer that represents a unique identifier for this managed thread.</returns>
  public int ManagedThreadId { get; }

  /// <summary>Gets or sets the name of the thread.</summary>
  /// <exception cref="T:System.InvalidOperationException">.NET 5 and earlier versions only: A set operation was requested, but the `Name` property has already been set.</exception>
  /// <returns>A string containing the name of the thread, or `null` if no name was set.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets a value indicating the scheduling priority of a thread.</summary>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has reached a final state, such as `System.Threading.ThreadState.Aborted`.</exception>
  /// <exception cref="T:System.ArgumentException">The value specified for a set operation is not a valid `System.Threading.ThreadPriority` value.</exception>
  /// <returns>One of the `System.Threading.ThreadPriority` values. The default value is `System.Threading.ThreadPriority.Normal`.</returns>
  public ThreadPriority Priority { get; set; }

  /// <summary>Gets a value containing the states of the current thread.</summary>
  /// <returns>One of the `System.Threading.ThreadState` values indicating the state of the current thread. The initial value is `System.Threading.ThreadState.Unstarted`.</returns>
  public ThreadState ThreadState { get; }

  /// <summary>Initializes a new instance of the `System.Threading.Thread` class, specifying a delegate that allows an object to be passed to the thread when the thread is started.</summary>
  /// <param name="start">A delegate that represents the methods to be invoked when this thread begins executing.</param>
  /// <exception cref="T:System.ArgumentNullException">`start` is `null`.</exception>
  public Thread(ParameterizedThreadStart start);

  /// <summary>Initializes a new instance of the `System.Threading.Thread` class, specifying a delegate that allows an object to be passed to the thread when the thread is started and specifying the maximum stack size for the thread.</summary>
  /// <param name="start">A `System.Threading.ParameterizedThreadStart` delegate that represents the methods to be invoked when this thread begins executing.</param>
  /// <param name="maxStackSize">The maximum stack size, in bytes, to be used by the thread, or 0 to use the default maximum stack size specified in the header for the executable. Important For partially trusted code, `maxStackSize` is ignored if it is greater than the default stack size. No exception is thrown.</param>
  /// <exception cref="T:System.ArgumentNullException">`start` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxStackSize` is less than zero.</exception>
  public Thread(ParameterizedThreadStart start, int maxStackSize);

  /// <summary>Initializes a new instance of the `System.Threading.Thread` class.</summary>
  /// <param name="start">A `System.Threading.ThreadStart` delegate that represents the methods to be invoked when this thread begins executing.</param>
  /// <exception cref="T:System.ArgumentNullException">The `start` parameter is `null`.</exception>
  public Thread(ThreadStart start);

  /// <summary>Initializes a new instance of the `System.Threading.Thread` class, specifying the maximum stack size for the thread.</summary>
  /// <param name="start">A `System.Threading.ThreadStart` delegate that represents the methods to be invoked when this thread begins executing.</param>
  /// <param name="maxStackSize">The maximum stack size, in bytes, to be used by the thread, or 0 to use the default maximum stack size specified in the header for the executable. Important For partially trusted code, `maxStackSize` is ignored if it is greater than the default stack size. No exception is thrown.</param>
  /// <exception cref="T:System.ArgumentNullException">`start` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxStackSize` is less than zero.</exception>
  public Thread(ThreadStart start, int maxStackSize);

  /// <summary>Raises a `System.Threading.ThreadAbortException` in the thread on which it is invoked, to begin the process of terminating the thread. Calling this method usually terminates the thread.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread that is being aborted is currently suspended.</exception>
  public void Abort();

  /// <summary>Raises a `System.Threading.ThreadAbortException` in the thread on which it is invoked, to begin the process of terminating the thread while also providing exception information about the thread termination. Calling this method usually terminates the thread.</summary>
  /// <param name="stateInfo">An object that contains application-specific information, such as state, which can be used by the thread being aborted.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread that is being aborted is currently suspended.</exception>
  public void Abort(object stateInfo);

  /// <summary>Allocates an unnamed data slot on all the threads. For better performance, use fields that are marked with the `System.ThreadStaticAttribute` attribute instead.</summary>
  /// <returns>The allocated named data slot on all threads.</returns>
  public static LocalDataStoreSlot AllocateDataSlot();

  /// <summary>Allocates a named data slot on all threads. For better performance, use fields that are marked with the `System.ThreadStaticAttribute` attribute instead.</summary>
  /// <param name="name">The name of the data slot to be allocated.</param>
  /// <exception cref="T:System.ArgumentException">A named data slot with the specified name already exists.</exception>
  /// <returns>The allocated named data slot on all threads.</returns>
  public static LocalDataStoreSlot AllocateNamedDataSlot(string name);

  /// <summary>Notifies a host that execution is about to enter a region of code in which the effects of a thread abort or unhandled exception might jeopardize other tasks in the application domain.</summary>
  public static void BeginCriticalRegion();

  /// <summary>Notifies a host that managed code is about to execute instructions that depend on the identity of the current physical operating system thread.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void BeginThreadAffinity();

  /// <summary>Turns off automatic cleanup of runtime callable wrappers (RCW) for the current thread.</summary>
  public void DisableComObjectEagerCleanup();

  /// <summary>Notifies a host that execution is about to enter a region of code in which the effects of a thread abort or unhandled exception are limited to the current task.</summary>
  public static void EndCriticalRegion();

  /// <summary>Notifies a host that managed code has finished executing instructions that depend on the identity of the current physical operating system thread.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public static void EndThreadAffinity();

  /// <summary>Eliminates the association between a name and a slot, for all threads in the process. For better performance, use fields that are marked with the `System.ThreadStaticAttribute` attribute instead.</summary>
  /// <param name="name">The name of the data slot to be freed.</param>
  public static void FreeNamedDataSlot(string name);

  /// <summary>Returns an `System.Threading.ApartmentState` value indicating the apartment state.</summary>
  /// <returns>One of the `System.Threading.ApartmentState` values indicating the apartment state of the managed thread. The default is `System.Threading.ApartmentState.Unknown`.</returns>
  public ApartmentState GetApartmentState();

  /// <summary>Returns a `System.Threading.CompressedStack` object that can be used to capture the stack for the current thread.</summary>
  /// <exception cref="T:System.InvalidOperationException">In all cases.</exception>
  public CompressedStack GetCompressedStack();

  /// <summary>Gets an ID used to indicate on which processor the current thread is executing.</summary>
  /// <returns>An integer representing the cached processor ID.</returns>
  public static int GetCurrentProcessorId();

  /// <summary>Retrieves the value from the specified slot on the current thread, within the current thread's current domain. For better performance, use fields that are marked with the `System.ThreadStaticAttribute` attribute instead.</summary>
  /// <param name="slot">The `System.LocalDataStoreSlot` from which to get the value.</param>
  /// <returns>The retrieved value.</returns>
  public static object GetData(LocalDataStoreSlot slot);

  /// <summary>Returns the current domain in which the current thread is running.</summary>
  /// <returns>An `System.AppDomain` representing the current application domain of the running thread.</returns>
  public static AppDomain GetDomain();

  /// <summary>Returns a unique application domain identifier.</summary>
  /// <returns>A 32-bit signed integer uniquely identifying the application domain.</returns>
  public static int GetDomainID();

  /// <summary>Returns a hash code for the current thread.</summary>
  /// <returns>An integer hash code value.</returns>
  public int GetHashCode();

  /// <summary>Looks up a named data slot. For better performance, use fields that are marked with the `System.ThreadStaticAttribute` attribute instead.</summary>
  /// <param name="name">The name of the local data slot.</param>
  /// <returns>A `System.LocalDataStoreSlot` allocated for this thread.</returns>
  public static LocalDataStoreSlot GetNamedDataSlot(string name);

  /// <summary>Interrupts a thread that is in the `System.Threading.ThreadState.WaitSleepJoin` thread state.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the appropriate `System.Security.Permissions.SecurityPermission`.</exception>
  public void Interrupt();

  /// <summary>Blocks the calling thread until the thread represented by this instance terminates, while continuing to perform standard COM and `SendMessage` pumping.</summary>
  /// <exception cref="T:System.Threading.ThreadStateException">The caller attempted to join a thread that is in the `System.Threading.ThreadState.Unstarted` state.</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread is interrupted while waiting.</exception>
  public void Join();

  /// <summary>Blocks the calling thread until the thread represented by this instance terminates or the specified time elapses, while continuing to perform standard COM and SendMessage pumping.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds to wait for the thread to terminate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `millisecondsTimeout` is negative and is not equal to `System.Threading.Timeout.Infinite` in milliseconds.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has not been started.</exception>
  /// <exception cref="T:System.ArgumentException">`millisecondsTimeout` is less than -1 (Timeout.Infinite).</exception>
  /// <exception cref="T:System.Threading.ThreadInterruptedException">The thread was interrupted while waiting.</exception>
  /// <returns>`true` if the thread has terminated; `false` if the thread has not terminated after the amount of time specified by the `millisecondsTimeout` parameter has elapsed.</returns>
  public bool Join(int millisecondsTimeout);

  /// <summary>Blocks the calling thread until the thread represented by this instance terminates or the specified time elapses, while continuing to perform standard COM and SendMessage pumping.</summary>
  /// <param name="timeout">A `System.TimeSpan` set to the amount of time to wait for the thread to terminate.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` is negative and is not equal to `System.Threading.Timeout.Infinite` in milliseconds, or is greater than `System.Int32.MaxValue` milliseconds.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The caller attempted to join a thread that is in the `System.Threading.ThreadState.Unstarted` state.</exception>
  /// <returns>`true` if the thread terminated; `false` if the thread has not terminated after the amount of time specified by the `timeout` parameter has elapsed.</returns>
  public bool Join(TimeSpan timeout);

  /// <summary>Synchronizes memory access as follows: The processor executing the current thread cannot reorder instructions in such a way that memory accesses prior to the call to `System.Threading.Thread.MemoryBarrier` execute after memory accesses that follow the call to `System.Threading.Thread.MemoryBarrier`.</summary>
  public static void MemoryBarrier();

  /// <summary>Cancels an `System.Threading.Thread.Abort(System.Object)` requested for the current thread.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">`Abort` was not invoked on the current thread.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required security permission for the current thread.</exception>
  public static void ResetAbort();

  /// <summary>Resumes a thread that has been suspended.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has not been started, is dead, or is not in the suspended state.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the appropriate `System.Security.Permissions.SecurityPermission`.</exception>
  public void Resume();

  /// <summary>Sets the apartment state of a thread before it is started.</summary>
  /// <param name="state">The new apartment state.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases on macOS and Linux.</exception>
  /// <exception cref="T:System.ArgumentException">`state` is not a valid apartment state.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has already been started.</exception>
  /// <exception cref="T:System.InvalidOperationException">The apartment state has already been initialized.</exception>
  public void SetApartmentState(ApartmentState state);

  /// <summary>Applies a captured `System.Threading.CompressedStack` to the current thread.</summary>
  /// <param name="stack">The `System.Threading.CompressedStack` object to be applied to the current thread.</param>
  /// <exception cref="T:System.InvalidOperationException">In all cases.</exception>
  public void SetCompressedStack(CompressedStack stack);

  /// <summary>Sets the data in the specified slot on the currently running thread, for that thread's current domain. For better performance, use fields marked with the `System.ThreadStaticAttribute` attribute instead.</summary>
  /// <param name="slot">The `System.LocalDataStoreSlot` in which to set the value.</param>
  /// <param name="data">The value to be set.</param>
  public static void SetData(LocalDataStoreSlot slot, object data);

  /// <summary>Suspends the current thread for the specified number of milliseconds.</summary>
  /// <param name="millisecondsTimeout">The number of milliseconds for which the thread is suspended. If the value of the `millisecondsTimeout` argument is zero, the thread relinquishes the remainder of its time slice to any thread of equal priority that is ready to run. If there are no other threads of equal priority that are ready to run, execution of the current thread is not suspended.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The time-out value is negative and is not equal to `System.Threading.Timeout.Infinite`.</exception>
  public static void Sleep(int millisecondsTimeout);

  /// <summary>Suspends the current thread for the specified amount of time.</summary>
  /// <param name="timeout">The amount of time for which the thread is suspended. If the value of the `timeout` argument is `System.TimeSpan.Zero`, the thread relinquishes the remainder of its time slice to any thread of equal priority that is ready to run. If there are no other threads of equal priority that are ready to run, execution of the current thread is not suspended.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value of `timeout` is negative and is not equal to `System.Threading.Timeout.Infinite` in milliseconds, or is greater than `System.Int32.MaxValue` milliseconds.</exception>
  public static void Sleep(TimeSpan timeout);

  /// <summary>Causes a thread to wait the number of times defined by the `iterations` parameter.</summary>
  /// <param name="iterations">A 32-bit signed integer that defines how long a thread is to wait.</param>
  public static void SpinWait(int iterations);

  /// <summary>Causes the operating system to change the state of the current instance to `System.Threading.ThreadState.Running`.</summary>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has already been started.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available to start this thread.</exception>
  public void Start();

  /// <summary>Causes the operating system to change the state of the current instance to `System.Threading.ThreadState.Running`, and optionally supplies an object containing data to be used by the method the thread executes.</summary>
  /// <param name="parameter">An object that contains data to be used by the method the thread executes.</param>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has already been started.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available to start this thread.</exception>
  /// <exception cref="T:System.InvalidOperationException">This thread was created using a `System.Threading.ThreadStart` delegate instead of a `System.Threading.ParameterizedThreadStart` delegate.</exception>
  public void Start(object parameter);

  /// <summary>Either suspends the thread, or if the thread is already suspended, has no effect.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has not been started or is dead.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the appropriate `System.Security.Permissions.SecurityPermission`.</exception>
  public void Suspend();

  /// <summary>Sets the apartment state of a thread before it is started.</summary>
  /// <param name="state">The new apartment state.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases on macOS and Linux.</exception>
  /// <exception cref="T:System.ArgumentException">`state` is not a valid apartment state.</exception>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread was started and has terminated, or the call is not being made from the thread's context while the thread is running.</exception>
  /// <returns>`true` if the apartment state is set; otherwise, `false`.</returns>
  public bool TrySetApartmentState(ApartmentState state);

  /// <summary>Causes the operating system to change the state of the current instance to `System.Threading.ThreadState.Running`.</summary>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has already been started.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available to start this thread.</exception>
  public void UnsafeStart();

  /// <summary>Causes the operating system to change the state of the current instance to `System.Threading.ThreadState.Running`, and optionally supplies an object containing data to be used by the method the thread executes.</summary>
  /// <param name="parameter">An object that contains data to be used by the method the thread executes.</param>
  /// <exception cref="T:System.Threading.ThreadStateException">The thread has already been started.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is not enough memory available to start this thread.</exception>
  /// <exception cref="T:System.InvalidOperationException">This thread was created using a `System.Threading.ThreadStart` delegate instead of a `System.Threading.ParameterizedThreadStart` delegate.</exception>
  public void UnsafeStart(object parameter);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static byte VolatileRead(ref byte address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static double VolatileRead(ref double address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static short VolatileRead(ref short address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static int VolatileRead(ref int address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static long VolatileRead(ref long address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static IntPtr VolatileRead(ref IntPtr address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static object VolatileRead(ref object address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static sbyte VolatileRead(ref sbyte address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static float VolatileRead(ref float address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static ushort VolatileRead(ref ushort address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static uint VolatileRead(ref uint address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static ulong VolatileRead(ref ulong address);

  /// <summary>Reads the value of a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears after this method in the code, the processor cannot move it before this method.</summary>
  /// <param name="address">The field to be read.</param>
  /// <returns>The value that was read.</returns>
  public static UIntPtr VolatileRead(ref UIntPtr address);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref byte address, byte value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref double address, double value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref short address, short value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref int address, int value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref long address, long value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref IntPtr address, IntPtr value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref object address, object value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref sbyte address, sbyte value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref float address, float value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref ushort address, ushort value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref uint address, uint value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref ulong address, ulong value);

  /// <summary>Writes a value to a field. On systems that require it, inserts a memory barrier that prevents the processor from reordering memory operations as follows: If a read or write appears before this method in the code, the processor cannot move it after this method.</summary>
  /// <param name="address">The field to which the value is to be written.</param>
  /// <param name="value">The value to be written.</param>
  public static void VolatileWrite(ref UIntPtr address, UIntPtr value);

  /// <summary>Causes the calling thread to yield execution to another thread that is ready to run on the current processor. The operating system selects the thread to yield to.</summary>
  /// <returns>`true` if the operating system switched execution to another thread; otherwise, `false`.</returns>
  public static bool Yield();
}
