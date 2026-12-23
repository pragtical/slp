using System;

/// <summary>Encapsulates a method that has one parameter and returns a value of the type specified by the `TResult` parameter.</summary>
/// <param name="arg">The parameter of the method that this delegate encapsulates.</param>
/// <returns>The return value of the method that this delegate encapsulates.</returns>
public class Func<T,TResult> : MulticastDelegate {

  /// <summary>Call `new Func(object, method)`.</summary>
  public Func(object object, IntPtr method);

  /// <summary>Call `Invoke(arg)` to obtain a `TResult` value.</summary>
  public TResult Invoke(T arg);

  /// <summary>Call `BeginInvoke(arg, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(T arg, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `TResult` value.</summary>
  public TResult EndInvoke(IAsyncResult result);
}
