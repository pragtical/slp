using System.ComponentModel.DataAnnotations;

/// <summary>Represents an attribute that is used to specify the filtering behavior for a column.</summary>
public class FilterUIHintAttribute : Attribute {

  /// <summary>Gets the name/value pairs that are used as parameters in the control's constructor.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>The name/value pairs that are used as parameters in the control's constructor.</returns>
  public IDictionary<string,object> ControlParameters { get; }

  /// <summary>Gets the name of the control to use for filtering.</summary>
  /// <returns>The name of the control to use for filtering.</returns>
  public string FilterUIHint { get; }

  /// <summary>Gets the name of the presentation layer that supports this control.</summary>
  /// <returns>The name of the presentation layer that supports this control.</returns>
  public string PresentationLayer { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.FilterUIHintAttribute` class by using the filter UI hint.</summary>
  /// <param name="filterUIHint">The name of the control to use for filtering.</param>
  public FilterUIHintAttribute(string filterUIHint);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.FilterUIHintAttribute` class by using the filter UI hint and presentation layer name.</summary>
  /// <param name="filterUIHint">The name of the control to use for filtering.</param>
  /// <param name="presentationLayer">The name of the presentation layer that supports this control.</param>
  public FilterUIHintAttribute(string filterUIHint, string presentationLayer);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.FilterUIHintAttribute` class by using the filter UI hint, presentation layer name, and control parameters.</summary>
  /// <param name="filterUIHint">The name of the control to use for filtering.</param>
  /// <param name="presentationLayer">The name of the presentation layer that supports this control.</param>
  /// <param name="controlParameters">The list of parameters for the control.</param>
  public FilterUIHintAttribute(string filterUIHint, string presentationLayer, params object[] controlParameters);

  /// <summary>Returns a value that indicates whether this attribute instance is equal to a specified object.</summary>
  /// <param name="obj">The object to compare with this attribute instance.</param>
  /// <returns>`true` if the passed object is equal to this attribute instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this attribute instance.</summary>
  /// <returns>This attribute instance hash code.</returns>
  public int GetHashCode();
}
