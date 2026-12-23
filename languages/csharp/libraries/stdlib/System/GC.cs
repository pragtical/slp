using System;

/// <summary>Controls the system garbage collector, a service that automatically reclaims unused memory.</summary>
public class GC {

  /// <summary>Gets the maximum number of generations that the system currently supports.</summary>
  /// <returns>A value that ranges from zero to the maximum number of supported generations.</returns>
  public static int MaxGeneration { get; }

  /// <summary>Informs the runtime of a large allocation of unmanaged memory that should be taken into account when scheduling garbage collection.</summary>
  /// <param name="bytesAllocated">The incremental amount of unmanaged memory that has been allocated.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bytesAllocated` is less than or equal to 0. -or- On a 32-bit computer, `bytesAllocated` is larger than `System.Int32.MaxValue`.</exception>
  public static void AddMemoryPressure(long bytesAllocated);

  /// <summary>Allocates an array.</summary>
  /// <param name="length">Specifies the length of the array.</param>
  /// <param name="pinned">Specifies whether the allocated array must be pinned.</param>
  /// <returns>An array object.</returns>
  public static T[] AllocateArray<T>(int length, bool pinned = false);

  /// <summary>Allocates an array while skipping zero-initialization, if possible.</summary>
  /// <param name="length">Specifies the length of the array.</param>
  /// <param name="pinned">Specifies whether the allocated array must be pinned.</param>
  /// <returns>An array object with uninitialized memory.</returns>
  public static T[] AllocateUninitializedArray<T>(int length, bool pinned = false);

  /// <summary>Cancels the registration of a garbage collection notification.</summary>
  /// <exception cref="T:System.InvalidOperationException">This member is not available when concurrent garbage collection is enabled. See the &lt;gcConcurrent&gt; runtime setting for information about how to disable concurrent garbage collection.</exception>
  public static void CancelFullGCNotification();

  /// <summary>Forces an immediate garbage collection of all generations.</summary>
  public static void Collect();

  /// <summary>Forces an immediate garbage collection from generation 0 through a specified generation.</summary>
  /// <param name="generation">The number of the oldest generation to be garbage collected.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`generation` is not valid.</exception>
  public static void Collect(int generation);

  /// <summary>Forces a garbage collection from generation 0 through a specified generation, at a time specified by a `System.GCCollectionMode` value.</summary>
  /// <param name="generation">The number of the oldest generation to be garbage collected.</param>
  /// <param name="mode">An enumeration value that specifies whether the garbage collection is forced (`System.GCCollectionMode.Default` or `System.GCCollectionMode.Forced`) or optimized (`System.GCCollectionMode.Optimized`).</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`generation` is not valid. -or- `mode` is not one of the `System.GCCollectionMode` values.</exception>
  public static void Collect(int generation, GCCollectionMode mode);

  /// <summary>Forces a garbage collection from generation 0 through a specified generation, at a time specified by a `System.GCCollectionMode` value, with a value specifying whether the collection should be blocking.</summary>
  /// <param name="generation">The number of the oldest generation to be garbage collected.</param>
  /// <param name="mode">An enumeration value that specifies whether the garbage collection is forced (`System.GCCollectionMode.Default` or `System.GCCollectionMode.Forced`) or optimized (`System.GCCollectionMode.Optimized`).</param>
  /// <param name="blocking">`true` to perform a blocking garbage collection; `false` to perform a background garbage collection where possible.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`generation` is not valid. -or- `mode` is not one of the `System.GCCollectionMode` values.</exception>
  public static void Collect(int generation, GCCollectionMode mode, bool blocking);

  /// <summary>Forces a garbage collection from generation 0 through a specified generation, at a time specified by a `System.GCCollectionMode` value, with values that specify whether the collection should be blocking and compacting.</summary>
  /// <param name="generation">The number of the oldest generation to be garbage collected.</param>
  /// <param name="mode">An enumeration value that specifies whether the garbage collection is forced (`System.GCCollectionMode.Default` or `System.GCCollectionMode.Forced`) or optimized (`System.GCCollectionMode.Optimized`).</param>
  /// <param name="blocking">`true` to perform a blocking garbage collection; `false` to perform a background garbage collection where possible.</param>
  /// <param name="compacting">`true` to compact the small object heap; `false` to sweep only.</param>
  public static void Collect(int generation, GCCollectionMode mode, bool blocking, bool compacting);

  /// <summary>Returns the number of times garbage collection has occurred for the specified generation of objects.</summary>
  /// <param name="generation">The generation of objects for which the garbage collection count is to be determined.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`generation` is less than 0.</exception>
  /// <returns>The number of times garbage collection has occurred for the specified generation since the process was started.</returns>
  public static int CollectionCount(int generation);

  /// <summary>Ends the no GC region latency mode.</summary>
  /// <exception cref="T:System.InvalidOperationException">The garbage collector is not in no GC region latency mode. -or- The no GC region latency mode was ended previously because a garbage collection was induced. -or- A memory allocation exceeded the amount specified in the call to the `System.GC.TryStartNoGCRegion(System.Int64)` method.</exception>
  public static void EndNoGCRegion();

  /// <summary>Gets the total number of bytes allocated to the current thread since the beginning of its lifetime.</summary>
  /// <returns>The total number of bytes allocated to the current thread since the beginning of its lifetime.</returns>
  public static long GetAllocatedBytesForCurrentThread();

  /// <summary>Gets the configurations used by the garbage collector.</summary>
  /// <returns>A read-only dictionary with the configuration names and values as the keys and values of the dictionary, respectively.</returns>
  public static IReadOnlyDictionary<string,object> GetConfigurationVariables();

  /// <summary>Gets garbage collection memory information.</summary>
  /// <returns>An object that contains information about the garbage collector's memory usage.</returns>
  public static GCMemoryInfo GetGCMemoryInfo();

  /// <summary>Gets garbage collection memory information.</summary>
  /// <param name="kind">The kind of collection for which to retrieve memory information.</param>
  /// <returns>An object that contains information about the garbage collector's memory usage.</returns>
  public static GCMemoryInfo GetGCMemoryInfo(GCKind kind);

  /// <summary>Returns the current generation number of the specified object.</summary>
  /// <param name="obj">The object that generation information is retrieved for.</param>
  /// <returns>The current generation number of `obj`, or `System.Int32.MaxValue`.</returns>
  public static int GetGeneration(object obj);

  /// <summary>Returns the current generation number of the target of a specified weak reference.</summary>
  /// <param name="wo">A `System.WeakReference` that refers to the target object whose generation number is to be determined.</param>
  /// <exception cref="T:System.ArgumentException">Garbage collection has already been performed on `wo`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The target of the weak reference has already been garbage collected.</exception>
  /// <returns>The current generation number of the target of `wo`, or `System.Int32.MaxValue`.</returns>
  public static int GetGeneration(WeakReference wo);

  /// <summary>Gets a count of the bytes allocated over the lifetime of the process. The returned value does not include any native allocations.</summary>
  /// <param name="precise">If `true`, gather a precise number; otherwise, gather an approximate count. Gathering a precise value entails a significant performance penalty.</param>
  /// <returns>The total number of bytes allocated over the lifetime of the process.</returns>
  public static long GetTotalAllocatedBytes(bool precise = false);

  /// <summary>Retrieves the heap size excluding fragmentation. For example if the total GC heap size is 100mb and fragmentation, ie, space taken up by free objects, takes up 40mb, this API would report 60mb. A parameter indicates whether this method can wait a short interval before returning, to allow the system to collect garbage and finalize objects.</summary>
  /// <param name="forceFullCollection">`true` to indicate that this method can wait for garbage collection to occur before returning; otherwise, `false`.</param>
  /// <returns>The heap size, in bytes, excluding fragmentation.</returns>
  public static long GetTotalMemory(bool forceFullCollection);

  /// <summary>Gets the total amount of time paused in GC since the beginning of the process.</summary>
  /// <returns>The total amount of time paused in GC since the beginning of the process.</returns>
  public static TimeSpan GetTotalPauseDuration();

  /// <summary>References the specified object, which makes it ineligible for garbage collection from the start of the current routine to the point where this method is called.</summary>
  /// <param name="obj">The object to reference.</param>
  public static void KeepAlive(object obj);

  /// <summary>Instructs the Garbage Collector to reconfigure itself by detecting the various memory limits on the system.</summary>
  /// <exception cref="T:System.InvalidOperationException">The hard limit is too low. This can happen if the heap hard limit that the refresh will set, either because of new AppData settings or implied by the container memory-limit changes, is lower than what's already committed. -or- The hard limit is invalid. This can happen, for example, with negative heap hard-limit percentages.</exception>
  public static void RefreshMemoryLimit();

  /// <summary>Specifies that a garbage collection notification should be raised when conditions favor full garbage collection and when the collection has been completed.</summary>
  /// <param name="maxGenerationThreshold">A number between 1 and 99 that specifies when the notification should be raised based on the objects allocated in generation 2.</param>
  /// <param name="largeObjectHeapThreshold">A number between 1 and 99 that specifies when the notification should be raised based on objects allocated in the large object heap.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`maxGenerationThreshold` or `largeObjectHeapThreshold` is not between 1 and 99.</exception>
  /// <exception cref="T:System.InvalidOperationException">This member is not available when concurrent garbage collection is enabled. See the &lt;gcConcurrent&gt; runtime setting for information about how to disable concurrent garbage collection.</exception>
  public static void RegisterForFullGCNotification(int maxGenerationThreshold, int largeObjectHeapThreshold);

  /// <summary>Registers a callback to be invoked when a certain amount of memory is allocated in the no GC region.</summary>
  /// <param name="totalSize">The total size of the no GC region.</param>
  /// <param name="callback">The callback to be executed when a certain amount of memory is allocated in the no GC region.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalSize` is less than or equal to 0.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `callback` argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The GC is not currently under a NoGC region. -or- Another callback is already registered. -or- The `totalSize` exceeds the size of the No GC region. -or- The operation to withhold memory for the callback failed.</exception>
  public static void RegisterNoGCRegionCallback(long totalSize, Action callback);

  /// <summary>Informs the runtime that unmanaged memory has been released and no longer needs to be taken into account when scheduling garbage collection.</summary>
  /// <param name="bytesAllocated">The amount of unmanaged memory that has been released.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bytesAllocated` is less than or equal to 0. -or- On a 32-bit computer, `bytesAllocated` is larger than `System.Int32.MaxValue`.</exception>
  public static void RemoveMemoryPressure(long bytesAllocated);

  /// <summary>Requests that the system call the finalizer for the specified object for which `System.GC.SuppressFinalize(System.Object)` has previously been called.</summary>
  /// <param name="obj">The object that a finalizer must be called for.</param>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`.</exception>
  public static void ReRegisterForFinalize(object obj);

  /// <summary>Requests that the common language runtime not call the finalizer for the specified object.</summary>
  /// <param name="obj">The object whose finalizer must not be executed.</param>
  /// <exception cref="T:System.ArgumentNullException">`obj` is `null`.</exception>
  public static void SuppressFinalize(object obj);

  /// <summary>Attempts to disallow garbage collection during the execution of a critical path if a specified amount of memory is available.</summary>
  /// <param name="totalSize">The amount of memory in bytes to allocate without triggering a garbage collection. It must be less than or equal to the size of an ephemeral segment. For information on the size of an ephemeral segment, see the "Ephemeral generations and segments" section in the Fundamentals of Garbage Collection article.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalSize` exceeds the ephemeral segment size.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process is already in no GC region latency mode.</exception>
  /// <returns>`true` if the runtime was able to commit the required amount of memory and the garbage collector is able to enter no GC region latency mode; otherwise, `false`.</returns>
  public static bool TryStartNoGCRegion(long totalSize);

  /// <summary>Attempts to disallow garbage collection during the execution of a critical path if a specified amount of memory is available, and controls whether the garbage collector does a full blocking garbage collection if not enough memory is initially available.</summary>
  /// <param name="totalSize">The amount of memory in bytes to allocate without triggering a garbage collection. It must be less than or equal to the size of an ephemeral segment. For information on the size of an ephemeral segment, see the "Ephemeral generations and segments" section in the Fundamentals of Garbage Collection article.</param>
  /// <param name="disallowFullBlockingGC">`true` to omit a full blocking garbage collection if the garbage collector is initially unable to allocate `totalSize` bytes; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalSize` exceeds the ephemeral segment size.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process is already in no GC region latency mode.</exception>
  /// <returns>`true` if the runtime was able to commit the required amount of memory and the garbage collector is able to enter no GC region latency mode; otherwise, `false`.</returns>
  public static bool TryStartNoGCRegion(long totalSize, bool disallowFullBlockingGC);

  /// <summary>Attempts to disallow garbage collection during the execution of a critical path if a specified amount of memory is available for the large object heap and the small object heap.</summary>
  /// <param name="totalSize">The amount of memory in bytes to allocate without triggering a garbage collection. `totalSize` -`lohSize` must be less than or equal to the size of an ephemeral segment. For information on the size of an ephemeral segment, see the "Ephemeral generations and segments" section in the Fundamentals of Garbage Collection article.</param>
  /// <param name="lohSize">The number of bytes in `totalSize` to use for large object heap (LOH) allocations.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalSize` - `lohSize` exceeds the ephemeral segment size.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process is already in no GC region latency mode.</exception>
  /// <returns>`true` if the runtime was able to commit the required amount of memory and the garbage collector is able to enter no GC region latency mode; otherwise, `false`.</returns>
  public static bool TryStartNoGCRegion(long totalSize, long lohSize);

  /// <summary>Attempts to disallow garbage collection during the execution of a critical path if a specified amount of memory is available for the large object heap and the small object heap, and controls whether the garbage collector does a full blocking garbage collection if not enough memory is initially available.</summary>
  /// <param name="totalSize">The amount of memory in bytes to allocate without triggering a garbage collection. `totalSize` -`lohSize` must be less than or equal to the size of an ephemeral segment. For information on the size of an ephemeral segment, see the "Ephemeral generations and segments" section in the Fundamentals of Garbage Collection article.</param>
  /// <param name="lohSize">The number of bytes in `totalSize` to use for large object heap (LOH) allocations.</param>
  /// <param name="disallowFullBlockingGC">`true` to omit a full blocking garbage collection if the garbage collector is initially unable to allocate the specified memory on the small object heap (SOH) and LOH; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`totalSize` - `lohSize` exceeds the ephemeral segment size.</exception>
  /// <exception cref="T:System.InvalidOperationException">The process is already in no GC region latency mode.</exception>
  /// <returns>`true` if the runtime was able to commit the required amount of memory and the garbage collector is able to enter no GC region latency mode; otherwise, `false`.</returns>
  public static bool TryStartNoGCRegion(long totalSize, long lohSize, bool disallowFullBlockingGC);

  /// <summary>Returns the status of a registered notification for determining whether a full, blocking garbage collection by the common language runtime is imminent.</summary>
  /// <returns>The status of the registered garbage collection notification.</returns>
  public static GCNotificationStatus WaitForFullGCApproach();

  /// <summary>Returns, in a specified time-out period, the status of a registered notification for determining whether a full, blocking garbage collection by the common language runtime is imminent.</summary>
  /// <param name="millisecondsTimeout">The length of time to wait before a notification status can be obtained. Specify -1 to wait indefinitely.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`millisecondsTimeout` must be either non-negative or less than or equal to `System.Int32.MaxValue` or -1.</exception>
  /// <returns>The status of the registered garbage collection notification.</returns>
  public static GCNotificationStatus WaitForFullGCApproach(int millisecondsTimeout);

  /// <summary>Returns, in a specified time-out period, the status of a registered notification for determining whether a full, blocking garbage collection by the common language runtime is imminent.</summary>
  /// <param name="timeout">The timeout on waiting for a full GC approach</param>
  /// <returns>The status of a registered full GC notification</returns>
  public static GCNotificationStatus WaitForFullGCApproach(TimeSpan timeout);

  /// <summary>Returns the status of a registered notification for determining whether a full, blocking garbage collection by the common language runtime has completed.</summary>
  /// <returns>The status of the registered garbage collection notification.</returns>
  public static GCNotificationStatus WaitForFullGCComplete();

  /// <summary>Returns, in a specified time-out period, the status of a registered notification for determining whether a full, blocking garbage collection by common language the runtime has completed.</summary>
  /// <param name="millisecondsTimeout">The length of time to wait before a notification status can be obtained. Specify -1 to wait indefinitely.</param>
  /// <exception cref="T:System.InvalidOperationException">`millisecondsTimeout` must be either non-negative or less than or equal to `System.Int32.MaxValue` or -1.</exception>
  /// <returns>The status of the registered garbage collection notification.</returns>
  public static GCNotificationStatus WaitForFullGCComplete(int millisecondsTimeout);

  /// <summary>Returns the status of a registered notification about whether a blocking garbage collection has completed. May wait indefinitely for a full collection.</summary>
  /// <param name="timeout">The timeout on waiting for a full collection</param>
  /// <returns>The status of a registered full GC notification</returns>
  public static GCNotificationStatus WaitForFullGCComplete(TimeSpan timeout);

  /// <summary>Suspends the current thread until the thread that is processing the queue of finalizers has emptied that queue.</summary>
  public static void WaitForPendingFinalizers();
}
