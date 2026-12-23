using System.Runtime.InteropServices.Swift;

/// <summary>Represents the Swift error context, indicating that the argument is the error context.</summary>
public struct SwiftError {

  /// <summary>Gets the pointer of the error context.</summary>
  public void* Value { get; }

  /// <summary>Creates a new instance of the SwiftError struct with the specified pointer value.</summary>
  /// <param name="value">The pointer value representing the error context.</param>
  public SwiftError(void* value);
}
