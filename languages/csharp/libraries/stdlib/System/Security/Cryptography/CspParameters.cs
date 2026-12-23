using System.Security.Cryptography;

/// <summary>Contains parameters that are passed to the cryptographic service provider (CSP) that performs cryptographic computations. This class cannot be inherited.</summary>
public class CspParameters {

  /// <summary>Represents the key container name for `System.Security.Cryptography.CspParameters`.</summary>
  public string KeyContainerName;

  /// <summary>Specifies whether an asymmetric key is created as a signature key or an exchange key.</summary>
  public int KeyNumber;

  /// <summary>Represents the provider name for `System.Security.Cryptography.CspParameters`.</summary>
  public string ProviderName;

  /// <summary>Represents the provider type code for `System.Security.Cryptography.CspParameters`.</summary>
  public int ProviderType;

  /// <summary>Represents the flags for `System.Security.Cryptography.CspParameters` that modify the behavior of the cryptographic service provider (CSP).</summary>
  /// <exception cref="T:System.ArgumentException">Value is not a valid enumeration value.</exception>
  /// <returns>An enumeration value, or a bitwise combination of enumeration values.</returns>
  public CspProviderFlags Flags { get; set; }

  /// <summary>Gets or sets a password associated with a smart card key.</summary>
  /// <returns>A password associated with a smart card key.</returns>
  public SecureString KeyPassword { get; set; }

  /// <summary>Gets or sets a handle to the unmanaged parent window for a smart card password dialog box.</summary>
  /// <returns>A handle to the parent window for a smart card password dialog box.</returns>
  public IntPtr ParentWindowHandle { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CspParameters` class.</summary>
  public CspParameters();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CspParameters` class with the specified provider type code.</summary>
  /// <param name="dwTypeIn">A provider type code that specifies the kind of provider to create.</param>
  public CspParameters(int dwTypeIn);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CspParameters` class with the specified provider type code and name.</summary>
  /// <param name="dwTypeIn">A provider type code that specifies the kind of provider to create.</param>
  /// <param name="strProviderNameIn">A provider name.</param>
  public CspParameters(int dwTypeIn, string strProviderNameIn);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CspParameters` class with the specified provider type code and name, and the specified container name.</summary>
  /// <param name="dwTypeIn">The provider type code that specifies the kind of provider to create.</param>
  /// <param name="strProviderNameIn">A provider name.</param>
  /// <param name="strContainerNameIn">A container name.</param>
  public CspParameters(int dwTypeIn, string strProviderNameIn, string strContainerNameIn);
}
