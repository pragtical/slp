using System;

/// <summary>Encapsulates a method that has a single parameter and does not return a value.</summary>
/// <param name="obj">The parameter of the method that this delegate encapsulates.</param>
public class Action<T> : MulticastDelegate {

  /// <summary>Call `new Action(object, method)`.</summary>
  public Action(object object, IntPtr method);

  /// <summary>Call `Invoke(obj)`.</summary>
  public void Invoke(T obj);

  /// <summary>Call `BeginInvoke(obj, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(T obj, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
