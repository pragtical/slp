using System.Runtime.ExceptionServices;

/// <summary>Use `ExceptionHandling` from `System.Runtime.ExceptionServices.ExceptionHandling`.</summary>
public class ExceptionHandling {

  /// <summary>Sets a handler for unhandled exceptions.</summary>
  /// <exception cref="T:System.ArgumentNullException">`handler` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">A handler has already been set.</exception>
  public static void SetUnhandledExceptionHandler(Func<Exception,bool> handler);

  /// <summary>Raises the `System.AppDomain.UnhandledException` event.</summary>
  /// <param name="exception">The exception to pass to event handlers.</param>
  public static void RaiseAppDomainUnhandledExceptionEvent(object exception);
}
