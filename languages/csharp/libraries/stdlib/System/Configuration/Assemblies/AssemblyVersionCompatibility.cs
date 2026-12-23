using System.Configuration.Assemblies;

/// <summary>Defines the different types of assembly version compatibility.</summary>
public enum AssemblyVersionCompatibility {

  /// <summary>The assembly cannot execute with other versions if they are executing on the same machine.</summary>
  SameMachine,

  /// <summary>The assembly cannot execute with other versions if they are executing in the same process.</summary>
  SameProcess,

  /// <summary>The assembly cannot execute with other versions if they are executing in the same application domain.</summary>
  SameDomain,
}
