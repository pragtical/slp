using System.IO.Pipes;

/// <summary>Provides security related APIs for the `System.IO.Pipes.NamedPipeServerStream` class.</summary>
public class NamedPipeServerStreamAcl {

  /// <summary>Creates a new instance of the `System.IO.Pipes.NamedPipeServerStream` class with the specified pipe name, pipe direction, maximum number of server instances, transmission mode, pipe options, recommended in and out buffer sizes, pipe security, inheritability mode, and pipe access rights.</summary>
  /// <param name="pipeName">The name of the pipe.</param>
  /// <param name="direction">One of the enumeration values that determines the direction of the pipe.</param>
  /// <param name="maxNumberOfServerInstances">The maximum number of server instances that share the same name. You can pass `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances` for this value.</param>
  /// <param name="transmissionMode">One of the enumeration values that determines the transmission mode of the pipe.</param>
  /// <param name="options">One of the enumeration values that determines how to open or create the pipe.</param>
  /// <param name="inBufferSize">The input buffer size.</param>
  /// <param name="outBufferSize">The output buffer size.</param>
  /// <param name="pipeSecurity">An object that determines the access control and audit security for the pipe.</param>
  /// <param name="inheritability">One of the enumeration values that determines whether the underlying handle can be inherited by child processes.</param>
  /// <param name="additionalAccessRights">One of the enumeration values that specifies the access rights of the pipe.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`pipeName` is empty.</exception>
  /// <exception cref="T:System.IO.IOException">`options` is `System.IO.Pipes.PipeOptions.None`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`options` contains an invalid flag. -or- `inBufferSize` or `outBufferSize` is less than zero. -or- `maxNumberOfServerInstances` is not a valid number: it should be greater than or equal to 1 and less than or equal to 254, or should be set to the value of `System.IO.Pipes.NamedPipeServerStream.MaxAllowedServerInstances`. -or- `inheritability` contains an invalid enum value. -or- `pipeName` is 'anonymous', which is reserved.</exception>
  /// <returns>A new named pipe server stream instance.</returns>
  public static NamedPipeServerStream Create(string pipeName, PipeDirection direction, int maxNumberOfServerInstances, PipeTransmissionMode transmissionMode, PipeOptions options, int inBufferSize, int outBufferSize, PipeSecurity pipeSecurity, HandleInheritability inheritability = 0, PipeAccessRights additionalAccessRights = 0);
}
