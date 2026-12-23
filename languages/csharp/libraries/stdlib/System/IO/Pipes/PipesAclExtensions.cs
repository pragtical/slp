using System.IO.Pipes;

/// <summary>Provides Windows-specific static extension methods for manipulating Access Control List (ACL) security attributes for pipe streams.</summary>
public class PipesAclExtensions {

  /// <summary>Returns the security information of a pipe stream.</summary>
  /// <param name="stream">The existing pipe stream from which to obtain the security information.</param>
  /// <returns>The security descriptors of all the access control sections of the pipe stream.</returns>
  public static PipeSecurity GetAccessControl(PipeStream stream);

  /// <summary>Changes the security attributes of an existing pipe stream.</summary>
  /// <param name="stream">An existing pipe stream.</param>
  /// <param name="pipeSecurity">The security information to apply to the pipe stream.</param>
  /// <exception cref="T:System.ArgumentNullException">`pipeSecurity` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`stream` is a disconnected `System.IO.Pipes.NamedPipeClientStream` instance.</exception>
  public static void SetAccessControl(PipeStream stream, PipeSecurity pipeSecurity);
}
