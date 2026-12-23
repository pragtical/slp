using System.ComponentModel.Design;

/// <summary>The exception that is thrown when an attempt to check out a file that is checked into a source code management program is canceled or fails.</summary>
public class CheckoutException : ExternalException {

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.CheckoutException` class that specifies that the check out was canceled. This field is read-only.</summary>
  public static CheckoutException Canceled;

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.CheckoutException` class with no associated message or error code.</summary>
  public CheckoutException();

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.CheckoutException` class with the specified message.</summary>
  /// <param name="message">A message describing the exception.</param>
  public CheckoutException(string message);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.CheckoutException` class with the specified detailed description and the specified exception.</summary>
  /// <param name="message">A detailed description of the error.</param>
  /// <param name="innerException">A reference to the inner exception that is the cause of this exception.</param>
  public CheckoutException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.CheckoutException` class with the specified message and error code.</summary>
  /// <param name="message">A message describing the exception.</param>
  /// <param name="errorCode">The error code to pass.</param>
  public CheckoutException(string message, int errorCode);
}
