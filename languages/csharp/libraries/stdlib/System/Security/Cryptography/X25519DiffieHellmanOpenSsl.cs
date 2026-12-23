using System.Security.Cryptography;

/// <summary>Use `X25519DiffieHellmanOpenSsl` from `System.Security.Cryptography.X25519DiffieHellmanOpenSsl`.</summary>
public class X25519DiffieHellmanOpenSsl : X25519DiffieHellman {

  /// <summary>Call `new X25519DiffieHellmanOpenSsl(pkeyHandle)`.</summary>
  public X25519DiffieHellmanOpenSsl(SafeEvpPKeyHandle pkeyHandle);

  /// <summary>Call `DuplicateKeyHandle()` to obtain a `SafeEvpPKeyHandle` value.</summary>
  public SafeEvpPKeyHandle DuplicateKeyHandle();
}
