using System.Threading;

/// <summary>The exception that is thrown when a call is made to the `System.Threading.Thread.Abort(System.Object)` method. This class cannot be inherited.</summary>
public class ThreadAbortException : SystemException {

  /// <summary>Gets an object that contains application-specific information related to the thread abort.</summary>
  /// <returns>An object containing application-specific information.</returns>
  public object ExceptionState { get; }
}
