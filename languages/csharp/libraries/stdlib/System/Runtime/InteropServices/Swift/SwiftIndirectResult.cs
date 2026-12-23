using System.Runtime.InteropServices.Swift;

/// <summary>Represents the Swift return buffer context.</summary>
public struct SwiftIndirectResult {

  /// <summary>Gets the pointer of the return buffer register.</summary>
  public void* Value { get; }

  /// <summary>Creates a new instance of the SwiftIndirectResult struct with the specified pointer value.</summary>
  /// <param name="value">The pointer value representing return buffer context.</param>
  public SwiftIndirectResult(void* value);
}
