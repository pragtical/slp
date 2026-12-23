using System.Runtime.InteropServices.Swift;

/// <summary>Represents the Swift 'self' context when the argument is Swift frozen struct T, which is either enregistered into multiple registers, or passed by reference in the 'self' register.</summary>
public struct SwiftSelf<T> {

  /// <summary>Gets the value representing the Swift frozen struct.</summary>
  public T Value { get; }

  /// <summary>Creates a new instance of the SwiftSelf struct with the specified value.</summary>
  /// <param name="value">The value representing the self context.</param>
  public SwiftSelf(T value);
}
