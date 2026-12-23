using System.Net.Mail;

/// <summary>Store email addresses that are associated with an email message.</summary>
public class MailAddressCollection : Collection<MailAddress> {

  /// <summary>Initializes an empty instance of the `System.Net.Mail.MailAddressCollection` class.</summary>
  public MailAddressCollection();

  /// <summary>Add a list of email addresses to the collection.</summary>
  /// <param name="addresses">The email addresses to add to the `System.Net.Mail.MailAddressCollection`. Multiple email addresses must be separated with a comma character (",").</param>
  /// <exception cref="T:System.ArgumentNullException">The `addresses` parameter is null.</exception>
  /// <exception cref="T:System.ArgumentException">The `addresses` parameter is an empty string.</exception>
  /// <exception cref="T:System.FormatException">The `addresses` parameter contains an email address that is invalid or not supported.</exception>
  public void Add(string addresses);

  /// <summary>Returns a string representation of the email addresses in this `System.Net.Mail.MailAddressCollection` object.</summary>
  /// <returns>A `System.String` containing the email addresses in this collection.</returns>
  public string ToString();
}
