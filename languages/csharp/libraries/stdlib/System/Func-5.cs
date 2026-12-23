using System;

/// <summary>Encapsulates a method that has four parameters and returns a value of the type specified by the `TResult` parameter.</summary>
/// <param name="arg1">The first parameter of the method that this delegate encapsulates.</param>
/// <param name="arg2">The second parameter of the method that this delegate encapsulates.</param>
/// <param name="arg3">The third parameter of the method that this delegate encapsulates.</param>
/// <param name="arg4">The fourth parameter of the method that this delegate encapsulates.</param>
/// <returns>The return value of the method that this delegate encapsulates.</returns>
public class Func<T1,T2,T3,T4,TResult> : MulticastDelegate {

  /// <summary>Call `new Func(object, method)`.</summary>
  public Func(object object, IntPtr method);

  /// <summary>Call `Invoke(arg1, arg2, arg3, arg4)` to obtain a `TResult` value.</summary>
  public TResult Invoke(T1 arg1, T2 arg2, T3 arg3, T4 arg4);

  /// <summary>Call `BeginInvoke(arg1, arg2, arg3, arg4, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(T1 arg1, T2 arg2, T3 arg3, T4 arg4, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `TResult` value.</summary>
  public TResult EndInvoke(IAsyncResult result);
}
