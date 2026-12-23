using System.Reflection;

/// <summary>Encapsulates access to a public or private key pair used to sign strong name assemblies.</summary>
public class StrongNameKeyPair {

  /// <summary>Gets the public part of the public key or public key token of the key pair.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>An array of type `byte` containing the public key or public key token of the key pair.</returns>
  public byte[] PublicKey { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.StrongNameKeyPair` class, building the key pair from a `byte` array.</summary>
  /// <param name="keyPairArray">An array of type `byte` containing the key pair.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyPairArray` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 6+ only: In all cases.</exception>
  public StrongNameKeyPair(byte[] keyPairArray);

  /// <summary>Initializes a new instance of the `System.Reflection.StrongNameKeyPair` class, building the key pair from a `FileStream`.</summary>
  /// <param name="keyPairFile">A `FileStream` containing the key pair.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyPairFile` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 6+ only: In all cases.</exception>
  public StrongNameKeyPair(FileStream keyPairFile);

  /// <summary>Initializes a new instance of the `System.Reflection.StrongNameKeyPair` class, building the key pair from a `String`.</summary>
  /// <param name="keyPairContainer">A string containing the key pair.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyPairContainer` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  public StrongNameKeyPair(string keyPairContainer);
}
