using System.Security.Cryptography;

/// <summary>Specifies whether to create an asymmetric signature key or an asymmetric exchange key.</summary>
public enum KeyNumber {

  /// <summary>An exchange key pair used to encrypt session keys so that they can be safely stored and exchanged with other users. This value corresponds to the AT_KEYEXCHANGE value used in the unmanaged Microsoft Cryptographic API (CAPI).</summary>
  Exchange,

  /// <summary>A signature key pair used for authenticating digitally signed messages or files. This value corresponds to the AT_SIGNATURE value used in the unmanaged Microsoft Cryptographic API (CAPI).</summary>
  Signature,
}
