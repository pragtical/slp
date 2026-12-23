using System.Data;

/// <summary>Specifies the type of a parameter within a query relative to the `System.Data.DataSet`.</summary>
public enum ParameterDirection {

  /// <summary>The parameter is an input parameter.</summary>
  Input,

  /// <summary>The parameter is an output parameter.</summary>
  Output,

  /// <summary>The parameter is capable of both input and output.</summary>
  InputOutput,

  /// <summary>The parameter represents a return value from an operation such as a stored procedure, built-in function, or user-defined function.</summary>
  ReturnValue,
}
