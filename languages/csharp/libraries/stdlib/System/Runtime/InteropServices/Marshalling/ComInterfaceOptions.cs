using System.Runtime.InteropServices.Marshalling;

/// <summary>Options for how to generate COM interface interop with the COM interop source generator.</summary>
public enum ComInterfaceOptions {

  /// <summary>No options specified.</summary>
  None,

  /// <summary>Generate a wrapper for managed objects to enable exposing them through the COM interface.</summary>
  ManagedObjectWrapper,

  /// <summary>Generate a wrapper for COM objects to enable exposing them through the managed interface.</summary>
  ComObjectWrapper,
}
