using System.Security.AccessControl;

/// <summary>Represents a combination of a user's identity, an access mask, and an access control type (allow or deny). An `System.Security.AccessControl.ObjectAccessRule` object also contains information about the type of object to which the rule applies, the type of child object that can inherit the rule, how the rule is inherited by child objects, and how that inheritance is propagated.</summary>
public class ObjectAccessRule : AccessRule {

  /// <summary>Gets the type of child object that can inherit the `System.Security.AccessControl.ObjectAccessRule` object.</summary>
  /// <returns>The type of child object that can inherit the `System.Security.AccessControl.ObjectAccessRule` object.</returns>
  public Guid InheritedObjectType { get; }

  /// <summary>Gets flags that specify if the `System.Security.AccessControl.ObjectAccessRule.ObjectType` and `System.Security.AccessControl.ObjectAccessRule.InheritedObjectType` properties of the `System.Security.AccessControl.ObjectAccessRule` object contain valid values.</summary>
  /// <returns>`System.Security.AccessControl.ObjectAceFlags.ObjectAceTypePresent` specifies that the `System.Security.AccessControl.ObjectAccessRule.ObjectType` property contains a valid value. `System.Security.AccessControl.ObjectAceFlags.InheritedObjectAceTypePresent` specifies that the `System.Security.AccessControl.ObjectAccessRule.InheritedObjectType` property contains a valid value. These values can be combined with a logical OR.</returns>
  public ObjectAceFlags ObjectFlags { get; }

  /// <summary>Gets the type of object to which the `System.Security.AccessControl.ObjectAccessRule` applies.</summary>
  /// <returns>The type of object to which the `System.Security.AccessControl.ObjectAccessRule` applies.</returns>
  public Guid ObjectType { get; }
}
