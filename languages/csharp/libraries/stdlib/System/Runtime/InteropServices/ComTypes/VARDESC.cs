using System.Runtime.InteropServices.ComTypes;

/// <summary>Describes a variable, constant, or data member.</summary>
public struct VARDESC {

  /// <summary>Contains information about a variable.</summary>
  public DESCUNION desc;

  /// <summary>Contains the variable type.</summary>
  public ELEMDESC elemdescVar;

  /// <summary>This field is reserved for future use.</summary>
  public string lpstrSchema;

  /// <summary>Indicates the member ID of a variable.</summary>
  public int memid;

  /// <summary>Defines how to marshal a variable.</summary>
  public VARKIND varkind;

  /// <summary>Defines the properties of a variable.</summary>
  public short wVarFlags;

  /// <summary>Contains information about a variable.</summary>
  public struct DESCUNION {

    /// <summary>Describes a symbolic constant.</summary>
    public IntPtr lpvarValue;

    /// <summary>Indicates the offset of this variable within the instance.</summary>
    public int oInst;
  }
}
