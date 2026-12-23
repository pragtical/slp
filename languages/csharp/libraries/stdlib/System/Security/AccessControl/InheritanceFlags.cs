using System.Security.AccessControl;

/// <summary>Inheritance flags specify the semantics of inheritance for access control entries (ACEs).</summary>
public enum InheritanceFlags {

  /// <summary>The ACE is not inherited by child objects.</summary>
  None,

  /// <summary>The ACE is inherited by child container objects.</summary>
  ContainerInherit,

  /// <summary>The ACE is inherited by child leaf objects.</summary>
  ObjectInherit,
}
