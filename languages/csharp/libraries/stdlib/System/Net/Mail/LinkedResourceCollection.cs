using System.Net.Mail;

/// <summary>Stores linked resources to be sent as part of an email message.</summary>
public class LinkedResourceCollection : Collection<LinkedResource> {

  /// <summary>Releases all resources used by the `System.Net.Mail.LinkedResourceCollection`.</summary>
  public void Dispose();
}
