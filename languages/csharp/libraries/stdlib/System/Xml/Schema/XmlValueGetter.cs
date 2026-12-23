using System.Xml.Schema;

/// <summary>A `delegate` used by the `System.Xml.Schema.XmlSchemaValidator` class to pass attribute, text, and white space values as a Common Language Runtime (CLR) type compatible with the XML Schema Definition Language (XSD) type of the attribute, text, or white space.</summary>
/// <returns>An object containing the attribute, text, or white space value. The object is a CLR type that corresponds to the XSD type of the attribute, text, or white space value.</returns>
public class XmlValueGetter : MulticastDelegate {

  /// <summary>Call `new XmlValueGetter(object, method)`.</summary>
  public XmlValueGetter(object object, IntPtr method);

  /// <summary>Call `Invoke()` to obtain a `object` value.</summary>
  public object Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `object` value.</summary>
  public object EndInvoke(IAsyncResult result);
}
