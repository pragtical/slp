using System;

/// <summary>Encapsulates a method that has no parameters and returns a value of the type specified by the `TResult` parameter.</summary>
/// <returns>The return value of the method that this delegate encapsulates.</returns>
public class Func<TResult> : MulticastDelegate {

  /// <summary>Call `new Func(object, method)`.</summary>
  public Func(object object, IntPtr method);

  /// <summary>Call `Invoke()` to obtain a `TResult` value.</summary>
  public TResult Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `TResult` value.</summary>
  public TResult EndInvoke(IAsyncResult result);
}
