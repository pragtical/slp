using System.Xml.Serialization;

/// <summary>Delegate used by the `System.Xml.Serialization.XmlSerializer` class for deserialization of types from SOAP-encoded, non-root XML data.</summary>
/// <returns>The object returned by the callback.</returns>
public class XmlSerializationReadCallback : MulticastDelegate {

  /// <summary>Call `new XmlSerializationReadCallback(object, method)`.</summary>
  public XmlSerializationReadCallback(object object, IntPtr method);

  /// <summary>Call `Invoke()` to obtain a `object` value.</summary>
  public object Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `object` value.</summary>
  public object EndInvoke(IAsyncResult result);
}
