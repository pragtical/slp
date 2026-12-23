using System.Runtime.InteropServices.JavaScript;

/// <summary>Represents an exception initiated from the JavaScript interop code.</summary>
public class JSException : Exception {

  /// <summary>Initializes a new instance of the JSException class with a specified error message.</summary>
  /// <param name="msg">The message that describes the error.</param>
  public JSException(string msg);
}
