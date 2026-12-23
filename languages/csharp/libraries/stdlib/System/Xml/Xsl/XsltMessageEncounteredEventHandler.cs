using System.Xml.Xsl;

/// <summary>Represents the method that will handle the `System.Xml.Xsl.XsltArgumentList.XsltMessageEncountered` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.Xml.Xsl.XsltMessageEncounteredEventArgs` containing the event data.</param>
public class XsltMessageEncounteredEventHandler : MulticastDelegate {

  /// <summary>Call `new XsltMessageEncounteredEventHandler(object, method)`.</summary>
  public XsltMessageEncounteredEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, XsltMessageEncounteredEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, XsltMessageEncounteredEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
