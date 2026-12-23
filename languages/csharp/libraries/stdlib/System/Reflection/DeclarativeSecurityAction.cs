using System.Reflection;

/// <summary>Specifies the security actions that can be performed using declarative security.</summary>
public enum DeclarativeSecurityAction {

  /// <summary>No declarative security action.</summary>
  None,

  /// <summary>Check that all callers in the call chain have been granted the specified permission.</summary>
  Demand,

  /// <summary>The calling code can access the resource identified by the current permission object, even if callers higher in the stack have not been granted permission to access the resource.</summary>
  Assert,

  /// <summary>Without further checks refuse Demand for the specified permission.</summary>
  Deny,

  /// <summary>Without further checks, refuse the demand for all permissions other than those specified.</summary>
  PermitOnly,

  /// <summary>Check that the immediate caller has been granted the specified permission.</summary>
  LinkDemand,

  /// <summary>The derived class inheriting the class or overriding a method is required to have the specified permission.</summary>
  InheritanceDemand,

  /// <summary>Request the minimum permissions required for code to run. This action can only be used within the scope of the assembly.</summary>
  RequestMinimum,

  /// <summary>Request additional permissions that are optional (not required to run). This request implicitly refuses all other permissions not specifically requested. This action can only be used within the scope of the assembly.</summary>
  RequestOptional,

  /// <summary>Request that permissions that might be misused not be granted to the calling code. This action can only be used within the scope of the assembly.</summary>
  RequestRefuse,
}
