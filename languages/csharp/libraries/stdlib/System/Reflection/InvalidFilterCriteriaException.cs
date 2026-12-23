using System.Reflection;

/// <summary>The exception that is thrown in `System.Type.FindMembers(System.Reflection.MemberTypes,System.Reflection.BindingFlags,System.Reflection.MemberFilter,System.Object)` when the filter criteria is not valid for the type of filter you are using.</summary>
public class InvalidFilterCriteriaException : ApplicationException {

  /// <summary>Initializes a new instance of the `System.Reflection.InvalidFilterCriteriaException` class with the default properties.</summary>
  public InvalidFilterCriteriaException();

  /// <summary>Initializes a new instance of the `System.Reflection.InvalidFilterCriteriaException` class with the given HRESULT and message string.</summary>
  /// <param name="message">The message text for the exception.</param>
  public InvalidFilterCriteriaException(string message);

  /// <summary>Initializes a new instance of the `System.Reflection.InvalidFilterCriteriaException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public InvalidFilterCriteriaException(string message, Exception inner);
}
