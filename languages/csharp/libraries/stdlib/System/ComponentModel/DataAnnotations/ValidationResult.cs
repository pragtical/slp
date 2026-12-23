using System.ComponentModel.DataAnnotations;

/// <summary>Represents a container for the results of a validation request.</summary>
public class ValidationResult {

  /// <summary>Represents the success of the validation.</summary>
  public static ValidationResult Success;

  /// <summary>Gets the error message for the validation.</summary>
  /// <returns>The error message for the validation.</returns>
  public string ErrorMessage { get; set; }

  /// <summary>Gets the collection of member names that indicate which fields have validation errors.</summary>
  /// <returns>The collection of member names that indicate which fields have validation errors.</returns>
  public IEnumerable<string> MemberNames { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.ValidationResult` class by using an error message.</summary>
  /// <param name="errorMessage">The error message.</param>
  public ValidationResult(string errorMessage);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.ValidationResult` class by using an error message and a list of members that have validation errors.</summary>
  /// <param name="errorMessage">The error message.</param>
  /// <param name="memberNames">The list of member names that have validation errors.</param>
  public ValidationResult(string errorMessage, IEnumerable<string> memberNames);

  /// <summary>Returns a string representation of the current validation result.</summary>
  /// <returns>The current validation result.</returns>
  public string ToString();
}
