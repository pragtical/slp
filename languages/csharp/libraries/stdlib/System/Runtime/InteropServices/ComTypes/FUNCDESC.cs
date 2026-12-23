using System.Runtime.InteropServices.ComTypes;

/// <summary>Defines a function description.</summary>
public struct FUNCDESC {

  /// <summary>Specifies the calling convention of a function.</summary>
  public CALLCONV callconv;

  /// <summary>Counts the total number of parameters.</summary>
  public short cParams;

  /// <summary>Counts the optional parameters.</summary>
  public short cParamsOpt;

  /// <summary>Counts the permitted return values.</summary>
  public short cScodes;

  /// <summary>Contains the return type of the function.</summary>
  public ELEMDESC elemdescFunc;

  /// <summary>Specifies whether the function is virtual, static, or dispatch-only.</summary>
  public FUNCKIND funckind;

  /// <summary>Specifies the type of a property function.</summary>
  public INVOKEKIND invkind;

  /// <summary>Indicates the array of `System.Runtime.InteropServices.ELEMDESC`.</summary>
  public IntPtr lprgelemdescParam;

  /// <summary>Stores the count of errors a function can return on a 16-bit system.</summary>
  public IntPtr lprgscode;

  /// <summary>Identifies the function member ID.</summary>
  public int memid;

  /// <summary>Specifies the offset in the VTBL for `System.Runtime.InteropServices.FUNCKIND.FUNC_VIRTUAL`.</summary>
  public short oVft;

  /// <summary>Indicates the `System.Runtime.InteropServices.FUNCFLAGS` of a function.</summary>
  public short wFuncFlags;
}
