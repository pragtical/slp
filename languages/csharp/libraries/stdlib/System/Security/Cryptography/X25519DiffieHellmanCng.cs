using System.Security.Cryptography;

/// <summary>Use `X25519DiffieHellmanCng` from `System.Security.Cryptography.X25519DiffieHellmanCng`.</summary>
public class X25519DiffieHellmanCng : X25519DiffieHellman {

  /// <summary>Call `new X25519DiffieHellmanCng(key)`.</summary>
  public X25519DiffieHellmanCng(CngKey key);

  /// <summary>Call `GetKey()` to obtain a `CngKey` value.</summary>
  public CngKey GetKey();
}
