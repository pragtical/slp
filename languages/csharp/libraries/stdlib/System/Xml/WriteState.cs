using System.Xml;

/// <summary>Specifies the state of the `System.Xml.XmlWriter`.</summary>
public enum WriteState {

  /// <summary>Indicates that a Write method has not yet been called.</summary>
  Start,

  /// <summary>Indicates that the prolog is being written.</summary>
  Prolog,

  /// <summary>Indicates that an element start tag is being written.</summary>
  Element,

  /// <summary>Indicates that an attribute value is being written.</summary>
  Attribute,

  /// <summary>Indicates that element content is being written.</summary>
  Content,

  /// <summary>Indicates that the `System.Xml.XmlWriter.Close` method has been called.</summary>
  Closed,

  /// <summary>An exception has been thrown, which has left the `System.Xml.XmlWriter` in an invalid state. You can call the `System.Xml.XmlWriter.Close` method to put the `System.Xml.XmlWriter` in the `System.Xml.WriteState.Closed` state. Any other `System.Xml.XmlWriter` method calls results in an `System.InvalidOperationException`.</summary>
  Error,
}
