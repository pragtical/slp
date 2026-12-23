using System;

/// <summary>Represents the size and the fragmenation of a generation on entry and on exit of the GC reported in `System.GCMemoryInfo`.</summary>
public struct GCGenerationInfo {

  /// <summary>Gets the fragmentation in bytes on exit from the reported collection.</summary>
  /// <returns>A number representing the fragmentation in bytes on exit from the reported collection.</returns>
  public long FragmentationAfterBytes { get; }

  /// <summary>Gets the fragmentation in bytes on entry to the reported collection.</summary>
  /// <returns>A number representing the fragmentation in bytes on entry to the reported collection.</returns>
  public long FragmentationBeforeBytes { get; }

  /// <summary>Gets the size in bytes on exit from the reported collection.</summary>
  /// <returns>A number representing the size in bytes on exit from the reported collection.</returns>
  public long SizeAfterBytes { get; }

  /// <summary>Gets the size in bytes on entry to the reported collection.</summary>
  /// <returns>A number representing the size in bytes on entry to the reported collection.</returns>
  public long SizeBeforeBytes { get; }
}
