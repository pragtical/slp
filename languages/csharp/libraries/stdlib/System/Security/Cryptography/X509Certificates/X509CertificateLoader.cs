using System.Security.Cryptography.X509Certificates;

/// <summary>Provides methods for loading an X.509 certificate or a PKCS#12 PFX that contains certificates.</summary>
public class X509CertificateLoader {

  /// <summary>Loads a single X.509 certificate from `data`, in either the PEM or DER encoding.</summary>
  /// <param name="data">The data to load.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The data did not load as a valid X.509 certificate.</exception>
  /// <returns>The certificate loaded from `data`.</returns>
  public static X509Certificate2 LoadCertificate(byte[] data);

  /// <summary>Loads a single X.509 certificate from `data`, in either the PEM or DER encoding.</summary>
  /// <param name="data">The data to load.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The data did not load as a valid X.509 certificate.</exception>
  /// <returns>The certificate loaded from `data`.</returns>
  public static X509Certificate2 LoadCertificate(ReadOnlySpan<byte> data);

  /// <summary>Loads a single X.509 certificate (in either the PEM or DER encoding) from the specified file.</summary>
  /// <param name="path">The path of the file to open.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The data did not load as a valid X.509 certificate.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred while loading the specified file.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2 LoadCertificateFromFile(string path);

  /// <summary>Loads the provided data as a PKCS#12 PFX and extracts a certificate.</summary>
  /// <param name="data">The data to load.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2 LoadPkcs12(byte[] data, string password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Loads the provided data as a PKCS#12 PFX and extracts a certificate.</summary>
  /// <param name="data">The data to load.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2 LoadPkcs12(ReadOnlySpan<byte> data, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Loads the provided data as a PKCS#12 PFX and returns a collection of all of the certificates therein.</summary>
  /// <param name="data">The data to load.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <returns>A collection of the certificates loaded from the input.</returns>
  public static X509Certificate2Collection LoadPkcs12Collection(byte[] data, string password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Loads the provided data as a PKCS#12 PFX and returns a collection of all of the certificates therein.</summary>
  /// <param name="data">The data to load.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`data` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <returns>A collection of the certificates loaded from the input.</returns>
  public static X509Certificate2Collection LoadPkcs12Collection(ReadOnlySpan<byte> data, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Opens the specified file, reads the contents as a PKCS#12 PFX and extracts a certificate. Loads the provided data as a PKCS#12 PFX and returns a collection of all of the certificates therein.</summary>
  /// <param name="path">The path of the file to open.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred while loading the specified file.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2Collection LoadPkcs12CollectionFromFile(string path, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Opens the specified file, reads the contents as a PKCS#12 PFX and extracts a certificate. Loads the provided data as a PKCS#12 PFX and returns a collection of all of the certificates therein.</summary>
  /// <param name="path">The path of the file to open.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred while loading the specified file.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2Collection LoadPkcs12CollectionFromFile(string path, string password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Opens the specified file, reads the contents as a PKCS#12 PFX and extracts a certificate.</summary>
  /// <param name="path">The path of the file to open.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred while loading the specified file.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2 LoadPkcs12FromFile(string path, ReadOnlySpan<char> password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);

  /// <summary>Opens the specified file, reads the contents as a PKCS#12 PFX and extracts a certificate.</summary>
  /// <param name="path">The path of the file to open.</param>
  /// <param name="password">The password to decrypt the contents of the PFX.</param>
  /// <param name="keyStorageFlags">A bitwise combination of the enumeration values that control where and how to import the private key associated with the returned certificate.</param>
  /// <param name="loaderLimits">Limits to apply when loading the PFX. A `null` value, the default, is equivalent to `System.Security.Cryptography.X509Certificates.Pkcs12LoaderLimits.Defaults`.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyStorageFlags` contains a value, or combination of values, that is not valid.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">`keyStorageFlags` contains a value that is not valid for the current platform.</exception>
  /// <exception cref="T:System.Security.Cryptography.X509Certificates.Pkcs12LoadLimitExceededException">The PKCS#12/PFX violated one or more constraints of `loaderLimits`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">An error occurred while loading the PKCS#12/PFX.</exception>
  /// <exception cref="T:System.IO.IOException">An error occurred while loading the specified file.</exception>
  /// <returns>The loaded certificate.</returns>
  public static X509Certificate2 LoadPkcs12FromFile(string path, string password, X509KeyStorageFlags keyStorageFlags = 0, Pkcs12LoaderLimits loaderLimits = default);
}
