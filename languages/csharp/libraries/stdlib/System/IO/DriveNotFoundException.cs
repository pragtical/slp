using System.IO;

/// <summary>The exception that is thrown when trying to access a drive or share that is not available.</summary>
public class DriveNotFoundException : IOException {

  /// <summary>Initializes a new instance of the `System.IO.DriveNotFoundException` class with its message string set to a system-supplied message and its HRESULT set to COR_E_DIRECTORYNOTFOUND.</summary>
  public DriveNotFoundException();

  /// <summary>Initializes a new instance of the `System.IO.DriveNotFoundException` class with the specified message string and the HRESULT set to COR_E_DIRECTORYNOTFOUND.</summary>
  /// <param name="message">A `System.String` object that describes the error. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public DriveNotFoundException(string message);

  /// <summary>Initializes a new instance of the `System.IO.DriveNotFoundException` class with the specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public DriveNotFoundException(string message, Exception innerException);
}
