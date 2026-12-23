using System.Runtime.InteropServices.Swift;

/// <summary>Represents the Swift 'self' context, indicating that the argument is the self context.</summary>
public struct SwiftSelf {

  /// <summary>Gets the pointer of the self context.</summary>
  public void* Value { get; }

  /// <summary>Creates a new instance of the SwiftSelf struct with the specified pointer value.</summary>
  /// <param name="value">The pointer value representing the self context.</param>
  public SwiftSelf(void* value);
}
