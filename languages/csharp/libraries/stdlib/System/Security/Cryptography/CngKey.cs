using System.Security.Cryptography;

/// <summary>Defines the core functionality for keys that are used with Cryptography Next Generation (CNG) objects.</summary>
public class CngKey {

  /// <summary>Gets the algorithm that is used by the key.</summary>
  /// <returns>An object that specifies the name of an encryption algorithm.</returns>
  public CngAlgorithm Algorithm { get; }

  /// <summary>Gets the algorithm group that is used by the key.</summary>
  /// <returns>An object that specifies the name of an encryption algorithm group.</returns>
  public CngAlgorithmGroup AlgorithmGroup { get; }

  /// <summary>Gets the export policy that is used by the key.</summary>
  /// <returns>An object that specifies the export policy for the key.</returns>
  public CngExportPolicies ExportPolicy { get; }

  /// <summary>Gets a safe handle that represents a native key (NCRYPT_KEY_HANDLE).</summary>
  /// <returns>A safe handle that represents the key.</returns>
  public SafeNCryptKeyHandle Handle { get; }

  /// <summary>Gets the persistence state of the key.</summary>
  /// <returns>`true` if the key is ephemeral; otherwise, `false`.</returns>
  public bool IsEphemeral { get; }

  /// <summary>Gets the scope (machine or user) of the key.</summary>
  /// <returns>`true` if the key is available on a machine-wide basis; `false` if the key is only for the current user.</returns>
  public bool IsMachineKey { get; }

  /// <summary>Gets the name of the key.</summary>
  /// <returns>The name of the key. If the key is ephemeral, the value is `null`.</returns>
  public string KeyName { get; }

  /// <summary>Gets the key size in bits.</summary>
  /// <returns>The key size in bits.</returns>
  public int KeySize { get; }

  /// <summary>Gets the cryptographic operations specified by the key.</summary>
  /// <returns>A bitwise combination of the enumeration values that specify the usages allowed for the key.</returns>
  public CngKeyUsages KeyUsage { get; }

  /// <summary>Gets or sets the window handle (HWND) that should be used for user interface (UI) prompts caused by accessing the key.</summary>
  /// <returns>The parent window handle for the key.</returns>
  public IntPtr ParentWindowHandle { get; set; }

  /// <summary>Gets the key storage provider (KSP) that manages the key.</summary>
  /// <returns>The KSP that manages the key.</returns>
  public CngProvider Provider { get; }

  /// <summary>Gets a native handle (an NCRYPT_PROV_HANDLE) to the key storage provider (KSP).</summary>
  /// <returns>A handle to the KSP.</returns>
  public SafeNCryptProviderHandle ProviderHandle { get; }

  /// <summary>Gets parameters that control the user interface (UI) for accessing the key.</summary>
  /// <returns>An object that contains configuration parameters for displaying the UI.</returns>
  public CngUIPolicy UIPolicy { get; }

  /// <summary>Gets the unique name for the key.</summary>
  /// <returns>An alternate name for the key. If the key is ephemeral, the value is `null`.</returns>
  public string UniqueName { get; }

  /// <summary>Creates a `System.Security.Cryptography.CngKey` object that can be used with the specified algorithm.</summary>
  /// <param name="algorithm">The algorithm that the key will be used with.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>An ephemeral key.</returns>
  public static CngKey Create(CngAlgorithm algorithm);

  /// <summary>Creates a named `System.Security.Cryptography.CngKey` object that provides the specified algorithm.</summary>
  /// <param name="algorithm">The algorithm that the key will be used with.</param>
  /// <param name="keyName">The key name. If a name is not provided, the key will not be persisted.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A persisted or ephemeral key that provides the specified algorithm.</returns>
  public static CngKey Create(CngAlgorithm algorithm, string keyName);

  /// <summary>Creates a named `System.Security.Cryptography.CngKey` object that provides the specified algorithm, using the supplied key creation parameters.</summary>
  /// <param name="algorithm">The algorithm that the key will be used with.</param>
  /// <param name="keyName">The key name. If a name is not provided, the key will not be persisted.</param>
  /// <param name="creationParameters">An object that specifies advanced parameters for the method, including the `System.Security.Cryptography.CngProvider`.</param>
  /// <exception cref="T:System.ArgumentNullException">`algorithm` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A persisted or ephemeral key that provides the specified algorithm.</returns>
  public static CngKey Create(CngAlgorithm algorithm, string keyName, CngKeyCreationParameters creationParameters);

  /// <summary>Removes the key that is associated with the object.</summary>
  /// <exception cref="T:System.ObjectDisposedException">An attempt was made to access a deleted key.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  public void Delete();

  /// <summary>Releases all resources used by the current instance of the `System.Security.Cryptography.CngKey` class.</summary>
  public void Dispose();

  /// <summary>Checks to see whether a named key exists in the default key storage provider (KSP).</summary>
  /// <param name="keyName">The key name.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>`true` if the named key exists in the default KSP; otherwise, `false`.</returns>
  public static bool Exists(string keyName);

  /// <summary>Checks to see whether a named key exists in the specified key storage provider (KSP).</summary>
  /// <param name="keyName">The key name.</param>
  /// <param name="provider">The KSP to check for the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` or `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>`true` if the named key exists in the specified provider; otherwise, `false`.</returns>
  public static bool Exists(string keyName, CngProvider provider);

  /// <summary>Checks to see whether a named key exists in the specified key storage provider (KSP), according to the specified options.</summary>
  /// <param name="keyName">The key name.</param>
  /// <param name="provider">The KSP to search for the key.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for opening a key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` or `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>`true` if the named key exists in the specified provider; otherwise, `false`.</returns>
  public static bool Exists(string keyName, CngProvider provider, CngKeyOpenOptions options);

  /// <summary>Exports the key material into a BLOB, in the specified format.</summary>
  /// <param name="format">An object that specifies the format of the key BLOB.</param>
  /// <exception cref="T:System.ArgumentNullException">`format` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors. Typically, the `System.Security.Cryptography.CngKey.ExportPolicy` does not allow the key to be exported.</exception>
  /// <returns>A BLOB that contains the key material in the specified format.</returns>
  public byte[] Export(CngKeyBlobFormat format);

  /// <summary>Gets a property, given a name and a set of property options.</summary>
  /// <param name="name">The name of the desired property.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for the named property.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>An object that contains the raw value of the specified property.</returns>
  public CngProperty GetProperty(string name, CngPropertyOptions options);

  /// <summary>Checks to see whether the specified property exists on the key.</summary>
  /// <param name="name">The property name to check.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specify options for the named property.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>`true` if the specified property is found; otherwise, `false`.</returns>
  public bool HasProperty(string name, CngPropertyOptions options);

  /// <summary>Creates a new key by importing the specified key material into the default key storage provider (KSP) and using the specified format.</summary>
  /// <param name="keyBlob">An array that contains the key information.</param>
  /// <param name="format">An object that specifies the format of the `keyBlob` array.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyBlob` or `format` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A new key.</returns>
  public static CngKey Import(byte[] keyBlob, CngKeyBlobFormat format);

  /// <summary>Creates a new key by importing the specified key material into the specified key storage provider (KSP), using the specified format.</summary>
  /// <param name="keyBlob">An array that contains the key information.</param>
  /// <param name="format">An object that specifies the format of the `keyBlob` array.</param>
  /// <param name="provider">The KSP.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyBlob`, `format`, or `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>A new key.</returns>
  public static CngKey Import(byte[] keyBlob, CngKeyBlobFormat format, CngProvider provider);

  /// <summary>Creates an instance of an `System.Security.Cryptography.CngKey` object by using a handle to an existing key.</summary>
  /// <param name="keyHandle">A handle to an existing key.</param>
  /// <param name="keyHandleOpenOptions">One of the enumeration values that indicates whether `keyHandle` represents an ephemeral key or a named key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`keyHandle` is invalid or malformed, or it is already closed. This exception is also thrown if the key is an ephemeral key that is created by the common language runtime (CLR), but the `System.Security.Cryptography.CngKeyHandleOpenOptions.EphemeralKey` value is not specified.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>An existing key.</returns>
  public static CngKey Open(SafeNCryptKeyHandle keyHandle, CngKeyHandleOpenOptions keyHandleOpenOptions);

  /// <summary>Creates an instance of an `System.Security.Cryptography.CngKey` object that represents an existing named key.</summary>
  /// <param name="keyName">The name of the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>An existing key.</returns>
  public static CngKey Open(string keyName);

  /// <summary>Creates an instance of an `System.Security.Cryptography.CngKey` object that represents an existing named key, using the specified key storage provider (KSP).</summary>
  /// <param name="keyName">The name of the key.</param>
  /// <param name="provider">The KSP that contains the key.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` or `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>An existing key.</returns>
  public static CngKey Open(string keyName, CngProvider provider);

  /// <summary>Creates an instance of an `System.Security.Cryptography.CngKey` object that represents an existing named key, using the specified key storage provider (KSP) and key open options.</summary>
  /// <param name="keyName">The name of the key.</param>
  /// <param name="provider">The KSP that contains the key.</param>
  /// <param name="openOptions">A bitwise combination of the enumeration values that specify options for opening the key, such as where the key is opened from (machine or user storage) and whether to suppress UI prompting.</param>
  /// <exception cref="T:System.ArgumentNullException">`keyName` or `provider` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">Cryptography Next Generation (CNG) is not supported on this system.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">All other errors.</exception>
  /// <returns>An existing key.</returns>
  public static CngKey Open(string keyName, CngProvider provider, CngKeyOpenOptions openOptions);

  /// <summary>Sets a named property on the key.</summary>
  /// <param name="property">The key property to set.</param>
  public void SetProperty(CngProperty property);
}
