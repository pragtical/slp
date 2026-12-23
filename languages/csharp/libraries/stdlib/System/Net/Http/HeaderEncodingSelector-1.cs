using System.Net.Http;

/// <summary>Represents a method that specifies the encoding to use when interpreting header values.</summary>
/// <param name="headerName">The name of the header to specify for the encoding.</param>
/// <param name="context">The type we are encoding/decoding the headers for.</param>
/// <returns>The encoding to use, or `null` to use the default behavior.</returns>
public class HeaderEncodingSelector<TContext> : MulticastDelegate {

  /// <summary>Call `new HeaderEncodingSelector(object, method)`.</summary>
  public HeaderEncodingSelector(object object, IntPtr method);

  /// <summary>Call `Invoke(headerName, context)` to obtain a `Encoding` value.</summary>
  public Encoding Invoke(string headerName, TContext context);

  /// <summary>Call `BeginInvoke(headerName, context, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(string headerName, TContext context, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `Encoding` value.</summary>
  public Encoding EndInvoke(IAsyncResult result);
}
