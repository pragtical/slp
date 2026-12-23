using System.Threading;

/// <summary>Represents the method that executes on a `System.Threading.Thread`.</summary>
/// <param name="obj">An object that contains data for the thread procedure.</param>
public class ParameterizedThreadStart : MulticastDelegate {

  /// <summary>Call `new ParameterizedThreadStart(object, method)`.</summary>
  public ParameterizedThreadStart(object object, IntPtr method);

  /// <summary>Call `Invoke(obj)`.</summary>
  public void Invoke(object obj);

  /// <summary>Call `BeginInvoke(obj, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object obj, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
