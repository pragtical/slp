using System.ComponentModel;

/// <summary>Defines members that data entity classes can implement to provide custom synchronous and asynchronous validation support.</summary>
public interface INotifyDataErrorInfo {

  /// <summary>Gets a value that indicates whether the entity has validation errors.</summary>
  /// <returns>`true` if the entity currently has validation errors; otherwise, `false`.</returns>
  public bool HasErrors { get; }

  /// <summary>Occurs when the validation errors have changed for a property or for the entire entity.</summary>
  public event EventHandler<DataErrorsChangedEventArgs> ErrorsChanged;

  /// <summary>Gets the validation errors for a specified property or for the entire entity.</summary>
  /// <param name="propertyName">The name of the property to retrieve validation errors for; or `null` or `System.String.Empty`, to retrieve entity-level errors.</param>
  /// <returns>The validation errors for the property or entity.</returns>
  public IEnumerable GetErrors(string propertyName);
}
