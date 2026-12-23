using System.Runtime.InteropServices;

/// <summary>Specifies flags for `System.Runtime.InteropServices.ComWrappers.CreateObject(System.IntPtr,System.Runtime.InteropServices.CreateObjectFlags,System.Object,System.Runtime.InteropServices.CreatedWrapperFlags@)`.</summary>
public enum CreatedWrapperFlags {

  /// <summary>Read `CreatedWrapperFlags.None` as a `CreatedWrapperFlags` value.</summary>
  None,

  /// <summary>The supplied external COM object implements the IReferenceTracker.</summary>
  TrackerObject,

  /// <summary>A managed object that doesn't keep the native object alive. The managed object represents an equivalent value.</summary>
  NonWrapping,
}
