using System.Resources;

/// <summary>The exception that is thrown if the main assembly does not contain the resources for the neutral culture, and an appropriate satellite assembly is missing.</summary>
public class MissingManifestResourceException : SystemException {

  /// <summary>Initializes a new instance of the `System.Resources.MissingManifestResourceException` class with default properties.</summary>
  public MissingManifestResourceException();

  /// <summary>Initializes a new instance of the `System.Resources.MissingManifestResourceException` class with the specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public MissingManifestResourceException(string message);

  /// <summary>Initializes a new instance of the `System.Resources.MissingManifestResourceException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MissingManifestResourceException(string message, Exception inner);
}
