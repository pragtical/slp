using System.Xml.Serialization;

/// <summary>Represents the method that handles the `System.Xml.Serialization.XmlSerializer.UnknownElement` event of an `System.Xml.Serialization.XmlSerializer`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Xml.Serialization.XmlElementEventArgs` that contains the event data.</param>
public class XmlElementEventHandler : MulticastDelegate {

  /// <summary>Call `new XmlElementEventHandler(object, method)`.</summary>
  public XmlElementEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, XmlElementEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, XmlElementEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
