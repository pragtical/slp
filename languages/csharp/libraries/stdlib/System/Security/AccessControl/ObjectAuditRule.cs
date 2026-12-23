using System.Security.AccessControl;

/// <summary>Represents a combination of a user's identity, an access mask, and audit conditions. An `System.Security.AccessControl.ObjectAuditRule` object also contains information about the type of object to which the rule applies, the type of child object that can inherit the rule, how the rule is inherited by child objects, and how that inheritance is propagated.</summary>
public class ObjectAuditRule : AuditRule {

  /// <summary>Gets the type of child object that can inherit the `System.Security.AccessControl.ObjectAuditRule` object.</summary>
  /// <returns>The type of child object that can inherit the `System.Security.AccessControl.ObjectAuditRule` object.</returns>
  public Guid InheritedObjectType { get; }

  /// <summary>`System.Security.AccessControl.ObjectAuditRule.ObjectType` and `System.Security.AccessControl.ObjectAuditRule.InheritedObjectType` properties of the `System.Security.AccessControl.ObjectAuditRule` object contain valid values.</summary>
  /// <returns>`System.Security.AccessControl.ObjectAceFlags.ObjectAceTypePresent` specifies that the `System.Security.AccessControl.ObjectAuditRule.ObjectType` property contains a valid value. `System.Security.AccessControl.ObjectAceFlags.InheritedObjectAceTypePresent` specifies that the `System.Security.AccessControl.ObjectAuditRule.InheritedObjectType` property contains a valid value. These values can be combined with a logical OR.</returns>
  public ObjectAceFlags ObjectFlags { get; }

  /// <summary>Gets the type of object to which the `System.Security.AccessControl.ObjectAuditRule` applies.</summary>
  /// <returns>The type of object to which the `System.Security.AccessControl.ObjectAuditRule` applies.</returns>
  public Guid ObjectType { get; }
}
