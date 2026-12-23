using System;

/// <summary>Encapsulates a method that has five parameters and does not return a value.</summary>
/// <param name="arg1">The first parameter of the method that this delegate encapsulates.</param>
/// <param name="arg2">The second parameter of the method that this delegate encapsulates.</param>
/// <param name="arg3">The third parameter of the method that this delegate encapsulates.</param>
/// <param name="arg4">The fourth parameter of the method that this delegate encapsulates.</param>
/// <param name="arg5">The fifth parameter of the method that this delegate encapsulates.</param>
public class Action<T1,T2,T3,T4,T5> : MulticastDelegate {

  /// <summary>Call `new Action(object, method)`.</summary>
  public Action(object object, IntPtr method);

  /// <summary>Call `Invoke(arg1, arg2, arg3, arg4, arg5)`.</summary>
  public void Invoke(T1 arg1, T2 arg2, T3 arg3, T4 arg4, T5 arg5);

  /// <summary>Call `BeginInvoke(arg1, arg2, arg3, arg4, arg5, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(T1 arg1, T2 arg2, T3 arg3, T4 arg4, T5 arg5, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
