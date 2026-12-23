using System.Runtime.InteropServices.ComTypes;

/// <summary>Describes how to transfer a structure element, parameter, or function return value between processes.</summary>
public enum PARAMFLAG {

  /// <summary>Does not specify whether the parameter passes or receives information.</summary>
  PARAMFLAG_NONE,

  /// <summary>The parameter passes information from the caller to the callee.</summary>
  PARAMFLAG_FIN,

  /// <summary>The parameter returns information from the callee to the caller.</summary>
  PARAMFLAG_FOUT,

  /// <summary>The parameter is the local identifier of a client application.</summary>
  PARAMFLAG_FLCID,

  /// <summary>The parameter is the return value of the member.</summary>
  PARAMFLAG_FRETVAL,

  /// <summary>The parameter is optional.</summary>
  PARAMFLAG_FOPT,

  /// <summary>The parameter has default behaviors defined.</summary>
  PARAMFLAG_FHASDEFAULT,

  /// <summary>The parameter has custom data.</summary>
  PARAMFLAG_FHASCUSTDATA,
}
