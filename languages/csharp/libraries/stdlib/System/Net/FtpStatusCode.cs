using System.Net;

/// <summary>Specifies the status codes returned for a File Transfer Protocol (FTP) operation.</summary>
public enum FtpStatusCode {

  /// <summary>Included for completeness, this value is never returned by servers.</summary>
  Undefined,

  /// <summary>Specifies that the response contains a restart marker reply. The text of the description that accompanies this status contains the user data stream marker and the server marker.</summary>
  RestartMarker,

  /// <summary>Specifies that the service is not available now; try your request later.</summary>
  ServiceTemporarilyNotAvailable,

  /// <summary>Specifies that the data connection is already open and the requested transfer is starting.</summary>
  DataAlreadyOpen,

  /// <summary>Specifies that the server is opening the data connection.</summary>
  OpeningData,

  /// <summary>Specifies that the command completed successfully.</summary>
  CommandOK,

  /// <summary>Specifies that the command is not implemented by the server because it is not needed.</summary>
  CommandExtraneous,

  /// <summary>Specifies the status of a directory.</summary>
  DirectoryStatus,

  /// <summary>Specifies the status of a file.</summary>
  FileStatus,

  /// <summary>Specifies the system type name using the system names published in the Assigned Numbers document published by the Internet Assigned Numbers Authority.</summary>
  SystemType,

  /// <summary>Specifies that the server is ready for a user login operation.</summary>
  SendUserCommand,

  /// <summary>Specifies that the server is closing the control connection.</summary>
  ClosingControl,

  /// <summary>Specifies that the server is closing the data connection and that the requested file action was successful.</summary>
  ClosingData,

  /// <summary>Specifies that the server is entering passive mode.</summary>
  EnteringPassive,

  /// <summary>Specifies that the user is logged in and can send commands.</summary>
  LoggedInProceed,

  /// <summary>Specifies that the server accepts the authentication mechanism specified by the client, and the exchange of security data is complete.</summary>
  ServerWantsSecureSession,

  /// <summary>Specifies that the requested file action completed successfully.</summary>
  FileActionOK,

  /// <summary>Specifies that the requested path name was created.</summary>
  PathnameCreated,

  /// <summary>Specifies that the server expects a password to be supplied.</summary>
  SendPasswordCommand,

  /// <summary>Specifies that the server requires a login account to be supplied.</summary>
  NeedLoginAccount,

  /// <summary>Specifies that the requested file action requires additional information.</summary>
  FileCommandPending,

  /// <summary>Specifies that the service is not available.</summary>
  ServiceNotAvailable,

  /// <summary>Specifies that the data connection cannot be opened.</summary>
  CantOpenData,

  /// <summary>Specifies that the connection has been closed.</summary>
  ConnectionClosed,

  /// <summary>Specifies that the requested action cannot be performed on the specified file because the file is not available or is being used.</summary>
  ActionNotTakenFileUnavailableOrBusy,

  /// <summary>Specifies that an error occurred that prevented the request action from completing.</summary>
  ActionAbortedLocalProcessingError,

  /// <summary>Specifies that the requested action cannot be performed because there is not enough space on the server.</summary>
  ActionNotTakenInsufficientSpace,

  /// <summary>Specifies that the command has a syntax error or is not a command recognized by the server.</summary>
  CommandSyntaxError,

  /// <summary>Specifies that one or more command arguments has a syntax error.</summary>
  ArgumentSyntaxError,

  /// <summary>Specifies that the command is not implemented by the FTP server.</summary>
  CommandNotImplemented,

  /// <summary>Specifies that the sequence of commands is not in the correct order.</summary>
  BadCommandSequence,

  /// <summary>Specifies that login information must be sent to the server.</summary>
  NotLoggedIn,

  /// <summary>Specifies that a user account on the server is required.</summary>
  AccountNeeded,

  /// <summary>Specifies that the requested action cannot be performed on the specified file because the file is not available.</summary>
  ActionNotTakenFileUnavailable,

  /// <summary>Specifies that the requested action cannot be taken because the specified page type is unknown. Page types are described in RFC 959 Section 3.1.2.3.</summary>
  ActionAbortedUnknownPageType,

  /// <summary>Specifies that the requested action cannot be performed.</summary>
  FileActionAborted,

  /// <summary>Specifies that the requested action cannot be performed on the specified file.</summary>
  ActionNotTakenFilenameNotAllowed,
}
