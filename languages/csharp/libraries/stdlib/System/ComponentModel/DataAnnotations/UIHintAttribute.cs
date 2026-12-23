using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the template or user control that Dynamic Data uses to display a data field.</summary>
public class UIHintAttribute : Attribute {

  /// <summary>Gets or sets the `System.Web.DynamicData.DynamicControlParameter` object to use to retrieve values from any data source.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>A collection of key/value pairs.</returns>
  public IDictionary<string,object> ControlParameters { get; }

  /// <summary>Gets or sets the presentation layer that uses the `System.ComponentModel.DataAnnotations.UIHintAttribute` class.</summary>
  /// <returns>The presentation layer that is used by this class.</returns>
  public string PresentationLayer { get; }

  /// <summary>Gets or sets the name of the field template to use to display the data field.</summary>
  /// <returns>The name of the field template that displays the data field.</returns>
  public string UIHint { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.UIHintAttribute` class by using a specified user control.</summary>
  /// <param name="uiHint">The user control to use to display the data field.</param>
  public UIHintAttribute(string uiHint);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.UIHintAttribute` class using the specified user control and specified presentation layer.</summary>
  /// <param name="uiHint">The user control (field template) to use to display the data field.</param>
  /// <param name="presentationLayer">The presentation layer that uses the class. Can be set to "HTML", "Silverlight", "WPF", or "WinForms".</param>
  public UIHintAttribute(string uiHint, string presentationLayer);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.UIHintAttribute` class by using the specified user control, presentation layer, and control parameters.</summary>
  /// <param name="uiHint">The user control (field template) to use to display the data field.</param>
  /// <param name="presentationLayer">The presentation layer that uses the class. Can be set to "HTML", "Silverlight", "WPF", or "WinForms".</param>
  /// <param name="controlParameters">The object to use to retrieve values from any data sources.</param>
  /// <exception cref="T:System.ArgumentException">`System.ComponentModel.DataAnnotations.UIHintAttribute.ControlParameters` is `null` or it is a constraint key. -or- The value of `System.ComponentModel.DataAnnotations.UIHintAttribute.ControlParameters` is not a string.</exception>
  public UIHintAttribute(string uiHint, string presentationLayer, params object[] controlParameters);

  /// <summary>Gets a value that indicates whether this instance is equal to the specified object.</summary>
  /// <param name="obj">The object to compare with this instance, or a `null` reference.</param>
  /// <returns>`true` if the specified object is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Gets the hash code for the current instance of the attribute.</summary>
  /// <returns>The attribute instance hash code.</returns>
  public int GetHashCode();
}
