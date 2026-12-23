using Microsoft.Extensions.Caching.Memory;

/// <summary>Represents the callback method that gets called when a cache entry expires.</summary>
/// <param name="key">The key of the entry being evicted.</param>
/// <param name="value">The value of the entry being evicted.</param>
/// <param name="reason">The `Microsoft.Extensions.Caching.Memory.EvictionReason`.</param>
/// <param name="state">The information that was passed when registering the callback.</param>
public class PostEvictionDelegate : MulticastDelegate {

  /// <summary>Call `new PostEvictionDelegate(object, method)`.</summary>
  public PostEvictionDelegate(object object, IntPtr method);

  /// <summary>Call `Invoke(key, value, reason, state)`.</summary>
  public void Invoke(object key, object value, EvictionReason reason, object state);

  /// <summary>Call `BeginInvoke(key, value, reason, state, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object key, object value, EvictionReason reason, object state, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
