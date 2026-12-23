using Microsoft.Win32.SafeHandles;

/// <summary>Provides a base class for Win32 critical handle implementations in which the value of -1 indicates an invalid handle.</summary>
public class CriticalHandleMinusOneIsInvalid : CriticalHandle {

  /// <summary>Gets a value that indicates whether the handle is invalid.</summary>
  /// <returns>`true` if the handle is not valid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }
}
