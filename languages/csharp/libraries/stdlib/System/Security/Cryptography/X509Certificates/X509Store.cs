using System.Security.Cryptography.X509Certificates;

/// <summary>Represents an X.509 store, which is a physical store where certificates are persisted and managed. This class cannot be inherited.</summary>
public class X509Store {

  /// <summary>Returns a collection of certificates located in an X.509 certificate store.</summary>
  /// <returns>A collection of certificates.</returns>
  public X509Certificate2Collection Certificates { get; }

  /// <summary>Gets a value that indicates whether the instance is connected to an open certificate store.</summary>
  /// <returns>`true` if the instance is connected to an open certificate store; otherwise, `false`.</returns>
  public bool IsOpen { get; }

  /// <summary>Gets the location of the X.509 certificate store.</summary>
  /// <returns>The location of the certificate store.</returns>
  public StoreLocation Location { get; }

  /// <summary>Gets the name of the X.509 certificate store.</summary>
  /// <returns>The name of the certificate store.</returns>
  public string Name { get; }

  /// <summary>Gets an `System.IntPtr` handle to an `HCERTSTORE` store.</summary>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The store is not open.</exception>
  /// <returns>A handle to an `HCERTSTORE` store.</returns>
  public IntPtr StoreHandle { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the personal certificates store of the current user.</summary>
  public X509Store();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using an Intptr handle to an `HCERTSTORE` store.</summary>
  /// <param name="storeHandle">A handle to an `HCERTSTORE` store.</param>
  /// <exception cref="T:System.ArgumentNullException">The `storeHandle` parameter is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The `storeHandle` parameter points to an invalid context.</exception>
  public X509Store(IntPtr storeHandle);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the personal certificate store from the specified store location value.</summary>
  /// <param name="storeLocation">One of the enumeration values that specifies the location of the X.509 certificate store.</param>
  public X509Store(StoreLocation storeLocation);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the specified store name from the current user's certificate stores.</summary>
  /// <param name="storeName">One of the enumeration values that specifies the name of the X.509 certificate store.</param>
  /// <exception cref="T:System.ArgumentException">`storeName` is not a valid name.</exception>
  public X509Store(StoreName storeName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the specified `System.Security.Cryptography.X509Certificates.StoreName` and `System.Security.Cryptography.X509Certificates.StoreLocation` values.</summary>
  /// <param name="storeName">One of the enumeration values that specifies the name of the X.509 certificate store.</param>
  /// <param name="storeLocation">One of the enumeration values that specifies the location of the X.509 certificate store.</param>
  /// <exception cref="T:System.ArgumentException">`storeLocation` is not a valid location or `storeName` is not a valid name.</exception>
  public X509Store(StoreName storeName, StoreLocation storeLocation);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the specified store name and store location values, then opens it using the specified flags.</summary>
  /// <param name="storeName">One of the enumeration values that specifies the name of the X.509 certificate store.</param>
  /// <param name="storeLocation">One of the enumeration values that specifies the location of the X.509 certificate store.</param>
  /// <param name="flags">A bitwise combination of enumeration values that specifies the way to open the X.509 certificate store.</param>
  /// <exception cref="T:System.ArgumentException">`storeLocation` is not a valid location or `storeName` is not a valid name.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The store cannot be opened.</exception>
  public X509Store(StoreName storeName, StoreLocation storeLocation, OpenFlags flags);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the specified store name.</summary>
  /// <param name="storeName">The name of the certificate store.</param>
  public X509Store(string storeName);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using a specified store name and store location.</summary>
  /// <param name="storeName">The name of the certificate store.</param>
  /// <param name="storeLocation">One of the enumeration values that specifies the location of the X.509 certificate store.</param>
  /// <exception cref="T:System.ArgumentException">`storeLocation` contains invalid values.</exception>
  public X509Store(string storeName, StoreLocation storeLocation);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509Store` class using the specified store name and store location values, then opens it using the specified flags.</summary>
  /// <param name="storeName">The name of the certificate store.</param>
  /// <param name="storeLocation">One of the enumeration values that specifies the location of the X.509 certificate store.</param>
  /// <param name="flags">A bitwise combination of enumeration values that specifies the way to open the X.509 certificate store.</param>
  /// <exception cref="T:System.ArgumentException">`storeLocation` is not a valid location.</exception>
  public X509Store(string storeName, StoreLocation storeLocation, OpenFlags flags);

  /// <summary>Adds a certificate to an X.509 certificate store.</summary>
  /// <param name="certificate">The certificate to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The certificate could not be added to the store.</exception>
  public void Add(X509Certificate2 certificate);

  /// <summary>Adds a collection of certificates to an X.509 certificate store.</summary>
  /// <param name="certificates">The collection of certificates to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificates` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void AddRange(X509Certificate2Collection certificates);

  /// <summary>Closes an X.509 certificate store.</summary>
  public void Close();

  /// <summary>Releases the resources used by this `System.Security.Cryptography.X509Certificates.X509Store`.</summary>
  public void Dispose();

  /// <summary>Opens an X.509 certificate store or creates a new store, depending on `System.Security.Cryptography.X509Certificates.OpenFlags` flag settings.</summary>
  /// <param name="flags">A bitwise combination of enumeration values that specifies the way to open the X.509 certificate store.</param>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">The store cannot be opened as requested.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">The store contains invalid values.</exception>
  public void Open(OpenFlags flags);

  /// <summary>Removes a certificate from an X.509 certificate store.</summary>
  /// <param name="certificate">The certificate to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificate` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void Remove(X509Certificate2 certificate);

  /// <summary>Removes a range of certificates from an X.509 certificate store.</summary>
  /// <param name="certificates">A range of certificates to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`certificates` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void RemoveRange(X509Certificate2Collection certificates);
}
