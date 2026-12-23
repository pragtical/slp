using System.Runtime.InteropServices;

/// <summary>Represents a wrapper class for handle resources.</summary>
public class CriticalHandle : CriticalFinalizerObject {

  /// <summary>Gets a value indicating whether the handle is closed.</summary>
  /// <returns>`true` if the handle is closed; otherwise, `false`.</returns>
  public bool IsClosed { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the handle value is invalid.</summary>
  /// <returns>`true` if the handle is valid; otherwise, `false`.</returns>
  public bool IsInvalid { get; }

  /// <summary>Marks the handle for releasing and freeing resources.</summary>
  public void Close();

  /// <summary>Releases all resources used by the `System.Runtime.InteropServices.CriticalHandle`.</summary>
  public void Dispose();

  /// <summary>Marks a handle as invalid.</summary>
  public void SetHandleAsInvalid();
}
