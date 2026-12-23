using Microsoft.Win32.SafeHandles;

/// <summary>Provides a wrapper class that represents the handle of an X.509 chain object. For more information, see `System.Security.Cryptography.X509Certificates.X509Chain`.</summary>
public class SafeX509ChainHandle : SafeHandleZeroOrMinusOneIsInvalid {

  /// <summary>Creates a `Microsoft.Win32.SafeHandles.SafeX509ChainHandle`.</summary>
  public SafeX509ChainHandle();
}
