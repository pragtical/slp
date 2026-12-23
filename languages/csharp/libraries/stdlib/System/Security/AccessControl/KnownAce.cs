using System.Security.AccessControl;

/// <summary>Encapsulates all Access Control Entry (ACE) types currently defined by Microsoft Corporation. All `System.Security.AccessControl.KnownAce` objects contain a 32-bit access mask and a `System.Security.Principal.SecurityIdentifier` object.</summary>
public class KnownAce : GenericAce {

  /// <summary>Gets or sets the access mask for this `System.Security.AccessControl.KnownAce` object.</summary>
  /// <returns>The access mask for this `System.Security.AccessControl.KnownAce` object.</returns>
  public int AccessMask { get; set; }

  /// <summary>Gets or sets the `System.Security.Principal.SecurityIdentifier` object associated with this `System.Security.AccessControl.KnownAce` object.</summary>
  /// <returns>The `System.Security.Principal.SecurityIdentifier` object associated with this `System.Security.AccessControl.KnownAce` object.</returns>
  public SecurityIdentifier SecurityIdentifier { get; set; }
}
