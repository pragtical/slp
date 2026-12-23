using System.Security;

/// <summary>Identifies which of the nonpublic `System.Security.SecurityCriticalAttribute` members are accessible by transparent code within the assembly.</summary>
public class SecurityTreatAsSafeAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Security.SecurityTreatAsSafeAttribute` class.</summary>
  public SecurityTreatAsSafeAttribute();
}
