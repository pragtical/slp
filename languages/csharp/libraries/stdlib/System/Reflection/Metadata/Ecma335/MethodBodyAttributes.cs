using System.Reflection.Metadata.Ecma335;

/// <summary>Defines method body attributes.</summary>
public enum MethodBodyAttributes {

  /// <summary>Performs no local memory initialization.</summary>
  None,

  /// <summary>Initializes any locals the method defines to zero and dynamically allocates local memory.</summary>
  InitLocals,
}
