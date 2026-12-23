using System.Security.Cryptography.X509Certificates;

/// <summary>Specifies characteristics of the X.500 distinguished name.</summary>
public enum X500DistinguishedNameFlags {

  /// <summary>The distinguished name has no special characteristics.</summary>
  None,

  /// <summary>The distinguished name is reversed.</summary>
  Reversed,

  /// <summary>The distinguished name uses semicolons.</summary>
  UseSemicolons,

  /// <summary>The distinguished name does not use the plus sign.</summary>
  DoNotUsePlusSign,

  /// <summary>The distinguished name does not use quotation marks.</summary>
  DoNotUseQuotes,

  /// <summary>The distinguished name uses commas.</summary>
  UseCommas,

  /// <summary>The distinguished name uses the new line character.</summary>
  UseNewLines,

  /// <summary>The distinguished name uses UTF8 encoding instead of Unicode character encoding.</summary>
  UseUTF8Encoding,

  /// <summary>The distinguished name uses T61 encoding.</summary>
  UseT61Encoding,

  /// <summary>Forces the distinguished name to encode specific X.500 keys as UTF-8 strings rather than printable Unicode strings. For more information and the list of X.500 keys affected, see the X500NameFlags enumeration.</summary>
  ForceUTF8Encoding,
}
