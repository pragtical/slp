using System.Runtime.InteropServices.ComTypes;

/// <summary>Contains a pointer to a bound-to `System.Runtime.InteropServices.FUNCDESC` structure, `System.Runtime.InteropServices.VARDESC` structure, or an `ITypeComp` interface.</summary>
public struct BINDPTR {

  /// <summary>Represents a pointer to a `System.Runtime.InteropServices.FUNCDESC` structure.</summary>
  public IntPtr lpfuncdesc;

  /// <summary>Represents a pointer to an `System.Runtime.InteropServices.ComTypes.ITypeComp` interface.</summary>
  public IntPtr lptcomp;

  /// <summary>Represents a pointer to a `System.Runtime.InteropServices.VARDESC` structure.</summary>
  public IntPtr lpvardesc;
}
