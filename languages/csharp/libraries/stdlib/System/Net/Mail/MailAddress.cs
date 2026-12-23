using System.Net.Mail;

/// <summary>Represents the address of an electronic mail sender or recipient.</summary>
public class MailAddress {

  /// <summary>Gets the email address specified when this instance was created.</summary>
  /// <returns>A `System.String` that contains the email address.</returns>
  public string Address { get; }

  /// <summary>Gets the display name composed from the display name and address information specified when this instance was created.</summary>
  /// <returns>A `System.String` that contains the display name; otherwise, `System.String.Empty` ("") if no display name information was specified when this instance was created.</returns>
  public string DisplayName { get; }

  /// <summary>Gets the host portion of the address specified when this instance was created.</summary>
  /// <returns>A `System.String` that contains the name of the host computer that accepts email for the `System.Net.Mail.MailAddress.User` property.</returns>
  public string Host { get; }

  /// <summary>Gets the user information from the address specified when this instance was created.</summary>
  /// <returns>A `System.String` that contains the user name portion of the `System.Net.Mail.MailAddress.Address`.</returns>
  public string User { get; }

  /// <summary>Initializes a new instance of the `System.Net.Mail.MailAddress` class using the specified address.</summary>
  /// <param name="address">A `System.String` that contains an email address.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">`address` is not in a recognized format.</exception>
  public MailAddress(string address);

  /// <summary>Initializes a new instance of the `System.Net.Mail.MailAddress` class using the specified address and display name.</summary>
  /// <param name="address">A `System.String` that contains an email address.</param>
  /// <param name="displayName">A `System.String` that contains the display name associated with `address`. This parameter can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">`address` is not in a recognized format. -or- `address` contains non-ASCII characters.</exception>
  public MailAddress(string address, string displayName);

  /// <summary>Initializes a new instance of the `System.Net.Mail.MailAddress` class using the specified address, display name, and encoding.</summary>
  /// <param name="address">A `System.String` that contains an email address.</param>
  /// <param name="displayName">A `System.String` that contains the display name associated with `address`.</param>
  /// <param name="displayNameEncoding">The `System.Text.Encoding` that defines the character set used for `displayName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`address` is `null`. -or- `displayName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`address` is `System.String.Empty` (""). -or- `displayName` is `System.String.Empty` ("").</exception>
  /// <exception cref="T:System.FormatException">`address` is not in a recognized format. -or- `address` contains non-ASCII characters.</exception>
  public MailAddress(string address, string displayName, Encoding displayNameEncoding);

  /// <summary>Compares two mail addresses.</summary>
  /// <param name="value">A `System.Net.Mail.MailAddress` instance to compare to the current instance.</param>
  /// <returns>`true` if the two mail addresses are equal; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns a hash value for a mail address.</summary>
  /// <returns>An integer hash value.</returns>
  public int GetHashCode();

  /// <summary>Returns a string representation of this instance.</summary>
  /// <returns>A `System.String` that contains the contents of this `System.Net.Mail.MailAddress`.</returns>
  public string ToString();

  /// <summary>Creates a new `System.Net.Mail.MailAddress`. Does not throw an exception if the object cannot be created.</summary>
  /// <param name="address">An email address.</param>
  /// <param name="result">When this method returns, contains the email address object if parsing succeeded.</param>
  /// <returns>`true` if the `System.Net.Mail.MailAddress` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(string address, out MailAddress result);

  /// <summary>Create a new `System.Net.Mail.MailAddress`. Does not throw an exception if the object cannot be created.</summary>
  /// <param name="address">An email address.</param>
  /// <param name="displayName">The display name associated with the address. This parameter can be `null`.</param>
  /// <param name="result">When this method returns, contains the email address object if parsing succeeded.</param>
  /// <returns>`true` if the `System.Net.Mail.MailAddress` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(string address, string displayName, out MailAddress result);

  /// <summary>Create a new `System.Net.Mail.MailAddress`. Does not throw an exception if the object cannot be created.</summary>
  /// <param name="address">An email address.</param>
  /// <param name="displayName">The display name associated with address. This parameter can be `null`.</param>
  /// <param name="displayNameEncoding">The encoding that defines the character set used for `displayName`.</param>
  /// <param name="result">When this method returns, contains the email address object if parsing succeeded.</param>
  /// <returns>`true` if the `System.Net.Mail.MailAddress` was successfully created; otherwise, `false`.</returns>
  public static bool TryCreate(string address, string displayName, Encoding displayNameEncoding, out MailAddress result);
}
