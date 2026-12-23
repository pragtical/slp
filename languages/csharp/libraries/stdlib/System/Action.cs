using System;

/// <summary>Encapsulates a method that has no parameters and does not return a value.</summary>
public class Action : MulticastDelegate {

  /// <summary>Call `new Action(object, method)`.</summary>
  public Action(object object, IntPtr method);

  /// <summary>Call `Invoke()`.</summary>
  public void Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
