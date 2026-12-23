using System.Net;

/// <summary>Specifies protocols for authentication.</summary>
public enum AuthenticationSchemes {

  /// <summary>No authentication is allowed. A client requesting an `System.Net.HttpListener` object with this flag set will always receive a 403 Forbidden status. Use this flag when a resource should never be served to a client.</summary>
  None,

  /// <summary>Specifies digest authentication.</summary>
  Digest,

  /// <summary>Negotiates with the client to determine the authentication scheme. If both client and server support Kerberos, it is used; otherwise, NTLM is used.</summary>
  Negotiate,

  /// <summary>Specifies NTLM authentication.</summary>
  Ntlm,

  /// <summary>Specifies Windows authentication.</summary>
  IntegratedWindowsAuthentication,

  /// <summary>Specifies basic authentication.</summary>
  Basic,

  /// <summary>Specifies anonymous authentication.</summary>
  Anonymous,
}
