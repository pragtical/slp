using System.Security.AccessControl;

/// <summary>Specifies the presence of object types for Access Control Entries (ACEs).</summary>
public enum ObjectAceFlags {

  /// <summary>No object types are present.</summary>
  None,

  /// <summary>The type of object that is associated with the ACE is present.</summary>
  ObjectAceTypePresent,

  /// <summary>The type of object that can inherit the ACE.</summary>
  InheritedObjectAceTypePresent,
}
