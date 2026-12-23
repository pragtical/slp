using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a chain-building engine for `System.Security.Cryptography.X509Certificates.X509Certificate2` certificates.</summary>
public class X509Chain {

  /// <summary>Gets a handle to an X.509 chain.</summary>
  /// <returns>An `System.IntPtr` handle to an X.509 chain.</returns>
  public IntPtr ChainContext { get; }

  /// <summary>Gets a collection of `System.Security.Cryptography.X509Certificates.X509ChainElement` objects.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ChainElementCollection` object.</returns>
  public X509ChainElementCollection ChainElements { get; }

  /// <summary>Gets or sets the `System.Security.Cryptography.X509Certificates.X509ChainPolicy` to use when building an X.509 certificate chain.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value being set for this property is `null`.</exception>
  /// <returns>The `System.Security.Cryptography.X509Certificates.X509ChainPolicy` object associated with this X.509 chain.</returns>
  public X509ChainPolicy ChainPolicy { get; set; }

  /// <summary>Gets the status of each element in an `System.Security.Cryptography.X509Certificates.X509Chain` object.</summary>
  /// <returns>An array of `System.Security.Cryptography.X509Certificates.X509ChainStatus` objects.</returns>
  public X509ChainStatus[] ChainStatus { get; }

  /// <summary>Gets a safe handle for this `System.Security.Cryptography.X509Certificates.X509Chain` instance.</summary>
  /// <returns>The safe handle for this `System.Security.Cryptography.X509Certificates.X509Chain` instance.</returns>
  public SafeX509ChainHandle SafeHandle { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Chain` class.</summary>
  public X509Chain();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Chain` class specifying a value that indicates whether the machine context should be used.</summary>
  /// <param name="useMachineContext">`true` to use the machine context; `false` to use the current user context.</param>
  public X509Chain(bool useMachineContext);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Chain` class using an `System.IntPtr` handle to an X.509 chain.</summary>
  /// <param name="chainContext">An `System.IntPtr` handle to an X.509 chain.</param>
  /// <exception cref="T:System.ArgumentNullException">The `chainContext` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `chainContext` parameter points to an invalid context.</exception>
  public X509Chain(IntPtr chainContext);

  /// <summary>Builds an X.509 chain using the policy specified in `System.Security.Cryptography.X509Certificates.X509ChainPolicy`.</summary>
  /// <param name="certificate">An `System.Security.Cryptography.X509Certificates.X509Certificate2` object.</param>
  /// <exception cref="T:System.ArgumentException">The `certificate` is not a valid certificate or is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `certificate` is unreadable.</exception>
  /// <returns>`true` if the X.509 certificate is valid; otherwise, `false`.</returns>
  public bool Build(X509Certificate2 certificate);

  /// <summary>Creates an `System.Security.Cryptography.X509Certificates.X509Chain` object after querying for the mapping defined in the CryptoConfig file, and maps the chain to that mapping.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Chain` object.</returns>
  public static X509Chain Create();

  /// <summary>Releases all of the resources used by this `System.Security.Cryptography.X509Certificates.X509Chain`.</summary>
  public void Dispose();

  /// <summary>Clears the current `System.Security.Cryptography.X509Certificates.X509Chain` object.</summary>
  public void Reset();
}
