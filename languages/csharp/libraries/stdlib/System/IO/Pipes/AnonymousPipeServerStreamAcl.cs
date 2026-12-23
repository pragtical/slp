using System.IO.Pipes;

/// <summary>Provides security related APIs for the `System.IO.Pipes.AnonymousPipeServerStream` class.</summary>
public class AnonymousPipeServerStreamAcl {

  /// <summary>Creates a new instance of the `System.IO.Pipes.AnonymousPipeServerStream` class with the specified pipe direction, inheritability mode, buffer size, and pipe security.</summary>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe. Anonymous pipes are unidirectional, so direction cannot be set to `System.IO.Pipes.PipeDirection.InOut`.</param>
  /// <param name="inheritability">One of the enumeration values that determines whether the underlying handle can be inherited by child processes.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than or equal to 0.</param>
  /// <param name="pipeSecurity">An object that determines the access control and audit security for the pipe.</param>
  /// <exception cref="T:System.NotSupportedException">`direction` is `System.IO.Pipes.PipeDirection.InOut`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`inheritability` is not set to a valid `System.IO.HandleInheritability` enum value. -or- `bufferSize` is less than 0.</exception>
  /// <returns>A new anonymous pipe server stream instance.</returns>
  public static AnonymousPipeServerStream Create(PipeDirection direction, HandleInheritability inheritability, int bufferSize, PipeSecurity pipeSecurity);
}
