using System.Runtime.InteropServices;

/// <summary>Specifies flags for the `System.Runtime.InteropServices.ComWrappers.GetOrCreateObjectForComInstance(System.IntPtr,System.Runtime.InteropServices.CreateObjectFlags)` method.</summary>
public enum CreateObjectFlags {

  /// <summary>Flag used to indicate no flags set.</summary>
  None,

  /// <summary>Indicates that the supplied external COM object implements the IReferenceTracker.</summary>
  TrackerObject,

  /// <summary>Indicates to ignore internal caching and always create a unique instance.</summary>
  UniqueInstance,

  /// <summary>Defined when COM aggregation is involved (that is an inner instance supplied).</summary>
  Aggregation,

  /// <summary>Check if the supplied instance is actually a wrapper and if so return the underlying managed object rather than creating a new wrapper. This matches the built-in RCW semantics for COM interop.</summary>
  Unwrap,
}
