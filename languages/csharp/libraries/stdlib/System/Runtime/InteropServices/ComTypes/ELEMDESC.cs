using System.Runtime.InteropServices.ComTypes;

/// <summary>Contains the type description and process transfer information for a variable, function, or a function parameter.</summary>
public struct ELEMDESC {

  /// <summary>Contains information about an element.</summary>
  public DESCUNION desc;

  /// <summary>Identifies the type of the element.</summary>
  public TYPEDESC tdesc;

  /// <summary>Contains information about an element.</summary>
  public struct DESCUNION {

    /// <summary>Contains information for remoting the element.</summary>
    public IDLDESC idldesc;

    /// <summary>Contains information about the parameter.</summary>
    public PARAMDESC paramdesc;
  }
}
