using System.Net.ServerSentEvents;

/// <summary>Encapsulates a method for parsing the bytes payload of a server-sent event.</summary>
/// <param name="eventType">The event's type.</param>
/// <param name="data">The event's payload bytes.</param>
/// <returns>The parsed `T`.</returns>
public class SseItemParser<T> : MulticastDelegate {

  /// <summary>Call `new SseItemParser(object, method)`.</summary>
  public SseItemParser(object object, IntPtr method);

  /// <summary>Call `Invoke(eventType, data)` to obtain a `T` value.</summary>
  public T Invoke(string eventType, ReadOnlySpan<byte> data);

  /// <summary>Call `BeginInvoke(eventType, data, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(string eventType, ReadOnlySpan<byte> data, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `T` value.</summary>
  public T EndInvoke(IAsyncResult result);
}
