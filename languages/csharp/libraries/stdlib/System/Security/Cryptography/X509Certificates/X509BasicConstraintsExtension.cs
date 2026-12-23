using System.Security.Cryptography.X509Certificates;

/// <summary>Defines the constraints set on a certificate. This class cannot be inherited.</summary>
public class X509BasicConstraintsExtension : X509Extension {

  /// <summary>Gets a value indicating whether a certificate is a certificate authority (CA) certificate.</summary>
  /// <returns>`true` if the certificate is a certificate authority (CA) certificate, otherwise, `false`.</returns>
  public bool CertificateAuthority { get; }

  /// <summary>Gets a value indicating whether a certificate has a restriction on the number of path levels it allows.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The extension cannot be decoded.</exception>
  /// <returns>`true` if the certificate has a restriction on the number of path levels it allows, otherwise, `false`.</returns>
  public bool HasPathLengthConstraint { get; }

  /// <summary>Gets the number of levels allowed in a certificate's path.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The extension cannot be decoded.</exception>
  /// <returns>An integer indicating the number of levels allowed in a certificate's path.</returns>
  public int PathLengthConstraint { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509BasicConstraintsExtension` class.</summary>
  public X509BasicConstraintsExtension();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509BasicConstraintsExtension` class. Parameters specify a value that indicates whether a certificate is a certificate authority (CA) certificate, a value that indicates whether the certificate has a restriction on the number of path levels it allows, the number of levels allowed in a certificate's path, and a value that indicates whether the extension is critical.</summary>
  /// <param name="certificateAuthority">`true` if the certificate is a certificate authority (CA) certificate; otherwise, `false`.</param>
  /// <param name="hasPathLengthConstraint">`true` if the certificate has a restriction on the number of path levels it allows; otherwise, `false`.</param>
  /// <param name="pathLengthConstraint">The number of levels allowed in a certificate's path.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509BasicConstraintsExtension(bool certificateAuthority, bool hasPathLengthConstraint, int pathLengthConstraint, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509BasicConstraintsExtension` class using an `System.Security.Cryptography.AsnEncodedData` object and a value that identifies whether the extension is critical.</summary>
  /// <param name="encodedBasicConstraints">The encoded data to use to create the extension.</param>
  /// <param name="critical">`true` if the extension is critical; otherwise, `false`.</param>
  public X509BasicConstraintsExtension(AsnEncodedData encodedBasicConstraints, bool critical);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509BasicConstraintsExtension` class using an `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The encoded data to use to create the extension.</param>
  public void CopyFrom(AsnEncodedData asnEncodedData);

  /// <summary>Creates an instance of `System.Security.Cryptography.X509Certificates.X509BasicConstraintsExtension` appropriate for a certificate authority, optionally including a path length constraint value.</summary>
  /// <param name="pathLengthConstraint">The longest valid length of a certificate chain between the certificate containing this extension and an end-entity certificate. The default is `null`, an unconstrained length.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`pathLengthConstraint` is a non-`null` value less than zero.</exception>
  /// <returns>The configured basic constraints extension.</returns>
  public static X509BasicConstraintsExtension CreateForCertificateAuthority(Nullable<int> pathLengthConstraint = default);

  /// <summary>Creates an instance of `System.Security.Cryptography.X509Certificates.X509BasicConstraintsExtension` appropriate for an end-entity certificate, optionally marking the extension as critical.</summary>
  /// <param name="critical">`true` to mark the extension as critical; `false` otherwise. The default is `false`.</param>
  /// <returns>The configured basic constraints extension.</returns>
  public static X509BasicConstraintsExtension CreateForEndEntity(bool critical = false);
}
