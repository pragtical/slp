using System.Security.Cryptography;

/// <summary>Specifies flags that modify the behavior of the cryptographic service providers (CSP).</summary>
public enum CspProviderFlags {

  /// <summary>Do not specify any settings.</summary>
  NoFlags,

  /// <summary>Use key information from the computer's key store.</summary>
  UseMachineKeyStore,

  /// <summary>Use key information from the default key container.</summary>
  UseDefaultKeyContainer,

  /// <summary>Use key information that cannot be exported.</summary>
  UseNonExportableKey,

  /// <summary>Use key information from the current key.</summary>
  UseExistingKey,

  /// <summary>Allow a key to be exported for archival or recovery.</summary>
  UseArchivableKey,

  /// <summary>Notify the user through a dialog box or another method when certain actions are attempting to use a key. This flag is not compatible with the `System.Security.Cryptography.CspProviderFlags.NoPrompt` flag.</summary>
  UseUserProtectedKey,

  /// <summary>Prevent the CSP from displaying any user interface (UI) for this context.</summary>
  NoPrompt,

  /// <summary>Create a temporary key that is released when the associated Rivest-Shamir-Adleman (RSA) object is closed. Do not use this flag if you want your key to be independent of the RSA object.</summary>
  CreateEphemeralKey,
}
