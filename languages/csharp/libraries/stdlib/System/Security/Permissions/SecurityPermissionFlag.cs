using System.Security.Permissions;

/// <summary>Specifies access flags for the security permission object.</summary>
public enum SecurityPermissionFlag {

  /// <summary>No security access.</summary>
  NoFlags,

  /// <summary>Ability to assert that all this code's callers have the requisite permission for the operation.</summary>
  Assertion,

  /// <summary>Ability to call unmanaged code. Since unmanaged code potentially allows other permissions to be bypassed, this is a dangerous permission that should only be granted to highly trusted code. It is used for such applications as calling native code using PInvoke or using COM interop.</summary>
  UnmanagedCode,

  /// <summary>Ability to skip verification of code in this assembly. Code that is unverifiable can be run if this permission is granted. This is a powerful permission that should be granted only to highly trusted code. This flag has no effect when used dynamically with stack modifiers such as `System.Security.CodeAccessPermission.Deny`, `System.Security.CodeAccessPermission.Assert`, and `System.Security.CodeAccessPermission.PermitOnly`.</summary>
  SkipVerification,

  /// <summary>Permission for the code to run. Without this permission, managed code will not be executed. This flag has no effect when used dynamically with stack modifiers such as `System.Security.CodeAccessPermission.Deny`, `System.Security.CodeAccessPermission.Assert`, and `System.Security.CodeAccessPermission.PermitOnly`.</summary>
  Execution,

  /// <summary>Ability to use certain advanced operations on threads.</summary>
  ControlThread,

  /// <summary>Ability to provide evidence, including the ability to alter the evidence provided by the common language runtime. This is a powerful permission that should only be granted to highly trusted code.</summary>
  ControlEvidence,

  /// <summary>Ability to view and modify policy. This is a powerful permission that should only be granted to highly trusted code.</summary>
  ControlPolicy,

  /// <summary>Ability to provide serialization services. Used by serialization formatters.</summary>
  SerializationFormatter,

  /// <summary>Ability to specify domain policy.</summary>
  ControlDomainPolicy,

  /// <summary>Ability to manipulate the principal object.</summary>
  ControlPrincipal,

  /// <summary>Ability to create and manipulate an `System.AppDomain`.</summary>
  ControlAppDomain,

  /// <summary>Permission to configure Remoting types and channels.</summary>
  RemotingConfiguration,

  /// <summary>Permission to plug code into the common language runtime infrastructure, such as adding Remoting Context Sinks, Envoy Sinks and Dynamic Sinks.</summary>
  Infrastructure,

  /// <summary>Permission to perform explicit binding redirection in the application configuration file. This includes redirection of .NET assemblies that have been unified as well as other assemblies found outside .NET.</summary>
  BindingRedirects,

  /// <summary>The unrestricted state of the permission.</summary>
  AllFlags,
}
