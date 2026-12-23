using Microsoft.Win32.SafeHandles;

/// <summary>Provides a safe handle that represents a memory-mapped file for sequential access.</summary>
public class SafeMemoryMappedFileHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Gets a value that indicates whether the handle is invalid.</summary>
  /// <returns>`true` if the handle is not valid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeMemoryMappedFileHandle`.</summary>
  public SafeMemoryMappedFileHandle();
}
