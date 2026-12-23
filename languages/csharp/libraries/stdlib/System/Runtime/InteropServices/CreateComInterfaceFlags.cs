using System.Runtime.InteropServices;

/// <summary>Specifies flags for the `System.Runtime.InteropServices.ComWrappers.GetOrCreateComInterfaceForObject(System.Object,System.Runtime.InteropServices.CreateComInterfaceFlags)` method.</summary>
public enum CreateComInterfaceFlags {

  /// <summary>Flag used to indicate no flags set.</summary>
  None,

  /// <summary>The caller will provide an IUnknown Vtable. This flag is useful in scenarios when the caller has no need to rely on an IUnknown instance that's used when it's not possible to run managed code (that is, during a garbage collection). This is common in traditional COM scenarios, but scenarios where Reference Tracker hosting calls the IUnknown API during a garbage collection are possible.</summary>
  CallerDefinedIUnknown,

  /// <summary>Flag used to indicate the COM interface should implement IReferenceTrackerTarget. When this flag is passed, the resulting COM interface will have an internal implementation of IUnknown, therefore, none should be supplied by the caller.</summary>
  TrackerSupport,
}
