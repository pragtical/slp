using System.Net.Security;

/// <summary>Specifies the statuses for a single step of an authentication exchange.</summary>
public enum NegotiateAuthenticationStatusCode {

  /// <summary>Operation completed successfully.</summary>
  Completed,

  /// <summary>Operation completed successfully but more tokens are to be exchanged with the other party.</summary>
  ContinueNeeded,

  /// <summary>Operation resulted in failure but no specific error code was given.</summary>
  GenericFailure,

  /// <summary>Channel binding mismatch between client and server.</summary>
  BadBinding,

  /// <summary>Unsupported authentication package was requested.</summary>
  Unsupported,

  /// <summary>Message was altered and failed an integrity check validation.</summary>
  MessageAltered,

  /// <summary>Referenced authentication context has expired.</summary>
  ContextExpired,

  /// <summary>Authentication credentials have expired.</summary>
  CredentialsExpired,

  /// <summary>Consistency checks performed on the credential failed.</summary>
  InvalidCredentials,

  /// <summary>Checks performed on the authentication token failed.</summary>
  InvalidToken,

  /// <summary>The supplied credentials were not valid for context acceptance, or the credential handle did not reference any credentials.</summary>
  UnknownCredentials,

  /// <summary>Requested protection level is not supported.</summary>
  QopNotSupported,

  /// <summary>Authentication token was identfied as duplicate, old, or out of expected sequence.</summary>
  OutOfSequence,

  /// <summary>Validation of RequiredProtectionLevel against negotiated protection level failed.</summary>
  SecurityQosFailed,

  /// <summary>Validation of the target name failed.</summary>
  TargetUnknown,

  /// <summary>Validation of the impersonation level failed.</summary>
  ImpersonationValidationFailed,
}
