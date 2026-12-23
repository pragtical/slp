using System.ComponentModel;

/// <summary>Provides the functionality to offer custom error information that a user interface can bind to.</summary>
public interface IDataErrorInfo {

  /// <summary>Gets an error message indicating what is wrong with this object.</summary>
  /// <returns>An error message indicating what is wrong with this object. The default is an empty string ("").</returns>
  public string Error { get; }

  /// <summary>Gets the error message for the property with the given name.</summary>
  /// <param name="columnName">The name of the property whose error message to get.</param>
  /// <returns>The error message for the property. The default is an empty string ("").</returns>
  public string Item { get; }
}
