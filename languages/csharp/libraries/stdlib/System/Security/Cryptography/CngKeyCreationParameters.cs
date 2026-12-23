using System.Security.Cryptography;

/// <summary>Contains advanced properties for key creation.</summary>
public class CngKeyCreationParameters {

  /// <summary>Gets or sets the key export policy.</summary>
  /// <returns>An object that specifies a key export policy. The default value is `null`, which indicates that the key storage provider's default export policy is set.</returns>
  public Nullable<CngExportPolicies> ExportPolicy { get; set; }

  /// <summary>Gets or sets the key creation options.</summary>
  /// <returns>An object that specifies options for creating keys. The default value is `null`, which indicates that the key storage provider's default key creation options are set.</returns>
  public CngKeyCreationOptions KeyCreationOptions { get; set; }

  /// <summary>Gets or sets the cryptographic operations that apply to the current key.</summary>
  /// <returns>A bitwise combination of one or more enumeration values that specify key usage. The default value is `null`, which indicates that the key storage provider's default key usage is set.</returns>
  public Nullable<CngKeyUsages> KeyUsage { get; set; }

  /// <summary>Enables a `System.Security.Cryptography.CngKey` object to be created with additional properties that are set before the key is finalized.</summary>
  /// <returns>A collection object that contains any additional parameters that you must set on a `System.Security.Cryptography.CngKey` object during key creation.</returns>
  public CngPropertyCollection Parameters { get; }

  /// <summary>Gets or sets the window handle that should be used as the parent window for dialog boxes that are created by Cryptography Next Generation (CNG) classes.</summary>
  /// <returns>The HWND of the parent window that is used for CNG dialog boxes.</returns>
  public IntPtr ParentWindowHandle { get; set; }

  /// <summary>Gets or sets the key storage provider (KSP) to create a key in.</summary>
  /// <exception cref="T:System.ArgumentNullException">The `System.Security.Cryptography.CngKeyCreationParameters.Provider` property is set to a `null` value.</exception>
  /// <returns>An object that specifies the KSP that a new key will be created in.</returns>
  public CngProvider Provider { get; set; }

  /// <summary>Gets or sets information about the user interface to display when a key is created or accessed.</summary>
  /// <returns>An object that contains details about the user interface shown by Cryptography Next Generation (CNG) classes when a key is created or accessed. A `null` value indicates that the key storage provider's default user interface policy is set.</returns>
  public CngUIPolicy UIPolicy { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.CngKeyCreationParameters` class.</summary>
  public CngKeyCreationParameters();
}
