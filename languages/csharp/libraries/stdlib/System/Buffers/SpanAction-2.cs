using System.Buffers;

/// <summary>Encapsulates a method that receives a span of objects of type `T` and a state object of type `TArg`.</summary>
/// <param name="span">A span of objects of type `T`.</param>
/// <param name="arg">A state object of type `TArg`.</param>
public class SpanAction<T,TArg> : MulticastDelegate {

  /// <summary>Call `new SpanAction(object, method)`.</summary>
  public SpanAction(object object, IntPtr method);

  /// <summary>Call `Invoke(span, arg)`.</summary>
  public void Invoke(Span<T> span, TArg arg);

  /// <summary>Call `BeginInvoke(span, arg, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(Span<T> span, TArg arg, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
