using System.Xml;

/// <summary>`delegate` for a callback method when closing the reader.</summary>
/// <param name="reader">The `System.Xml.XmlDictionaryReader` that fires the `OnClose` event.</param>
public class OnXmlDictionaryReaderClose : MulticastDelegate {

  /// <summary>Call `new OnXmlDictionaryReaderClose(object, method)`.</summary>
  public OnXmlDictionaryReaderClose(object object, IntPtr method);

  /// <summary>Call `Invoke(reader)`.</summary>
  public void Invoke(XmlDictionaryReader reader);

  /// <summary>Call `BeginInvoke(reader, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(XmlDictionaryReader reader, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
