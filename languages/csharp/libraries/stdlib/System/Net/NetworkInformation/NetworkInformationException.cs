using System.Net.NetworkInformation;

/// <summary>The exception that is thrown when an error occurs while retrieving network information.</summary>
public class NetworkInformationException : Win32Exception {

  /// <summary>Gets the `Win32` error code for this exception.</summary>
  /// <returns>An `System.Int32` value that contains the `Win32` error code.</returns>
  public int ErrorCode { get; }

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.NetworkInformationException` class.</summary>
  public NetworkInformationException();

  /// <summary>Initializes a new instance of the `System.Net.NetworkInformation.NetworkInformationException` class with the specified error code.</summary>
  /// <param name="errorCode">A `Win32` error code.</param>
  public NetworkInformationException(int errorCode);
}
