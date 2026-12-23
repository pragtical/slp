using System.Diagnostics;

/// <summary>Defines the callback to be used in `System.Diagnostics.ActivityListener` to receive notifications when exceptions are added to the `System.Diagnostics.Activity`.</summary>
public class ExceptionRecorder : MulticastDelegate {

  /// <summary>Call `new ExceptionRecorder(object, method)`.</summary>
  public ExceptionRecorder(object object, IntPtr method);

  /// <summary>Call `Invoke(activity, exception, tags)`.</summary>
  public void Invoke(Activity activity, Exception exception, ref TagList tags);

  /// <summary>Call `BeginInvoke(activity, exception, tags, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(Activity activity, Exception exception, ref TagList tags, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(tags, result)`.</summary>
  public void EndInvoke(ref TagList tags, IAsyncResult result);
}
