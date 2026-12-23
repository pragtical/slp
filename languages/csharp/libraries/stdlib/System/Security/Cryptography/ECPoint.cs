using System.Security.Cryptography;

/// <summary>Represents a (X,Y) coordinate pair for elliptic curve cryptography (ECC) structures.</summary>
public struct ECPoint {

  /// <summary>Represents the X coordinate.</summary>
  public byte[] X;

  /// <summary>Represents the Y coordinate.</summary>
  public byte[] Y;
}
