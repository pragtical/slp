using System.Security.Cryptography;

/// <summary>Represents the standard parameters for the elliptic curve cryptography (ECC) algorithm.</summary>
public struct ECParameters {

  /// <summary>Represents the curve associated with the public key (`System.Security.Cryptography.ECParameters.Q`) and the optional private key (`System.Security.Cryptography.ECParameters.D`).</summary>
  public ECCurve Curve;

  /// <summary>Represents the private key `D` for the elliptic curve cryptography (ECC) algorithm, stored in big-endian format.</summary>
  public byte[] D;

  /// <summary>Represents the public key `Q` for the elliptic curve cryptography (ECC) algorithm.</summary>
  public ECPoint Q;

  /// <summary>Validates the current object.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The key or curve parameters are not valid for the current curve type.</exception>
  public void Validate();
}
