using System.ComponentModel.Design;

/// <summary>Provides a base class for getting and setting option values for a designer.</summary>
public class DesignerOptionService {

  /// <summary>Gets the options collection for this service.</summary>
  /// <returns>A `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection` populated with available designer options.</returns>
  public DesignerOptionCollection Options { get; }

  /// <summary>Contains a collection of designer options. This class cannot be inherited.</summary>
  public class DesignerOptionCollection {

    /// <summary>Gets the number of child option collections this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection` contains.</summary>
    /// <returns>The number of child option collections this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection` contains.</returns>
    public int Count { get; }

    /// <summary>Gets the child collection at the given index.</summary>
    /// <param name="index">The zero-based index of the child collection to get.</param>
    /// <returns>The child collection at the specified index.</returns>
    public DesignerOptionCollection Item { get; }

    /// <summary>Gets the child collection at the given name.</summary>
    /// <param name="name">The name of the child collection.</param>
    /// <returns>The child collection with the name specified by the `name` parameter, or `null` if the name is not found.</returns>
    public DesignerOptionCollection Item { get; }

    /// <summary>Gets the name of this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection`.</summary>
    /// <returns>The name of this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection`.</returns>
    public string Name { get; }

    /// <summary>Gets the parent collection object.</summary>
    /// <returns>The parent collection object, or `null` if there is no parent.</returns>
    public DesignerOptionCollection Parent { get; }

    /// <summary>Gets the collection of properties offered by this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection`, along with all of its children.</summary>
    /// <returns>The collection of properties offered by this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection`, along with all of its children.</returns>
    public PropertyDescriptorCollection Properties { get; }

    /// <summary>Copies the entire collection to a compatible one-dimensional `System.Array`, starting at the specified index of the target array.</summary>
    /// <param name="array">The one-dimensional `System.Array` that is the destination of the elements copied from the collection. The `array` must have zero-based indexing.</param>
    /// <param name="index">The zero-based index in `array` at which copying begins.</param>
    public void CopyTo(Array array, int index);

    /// <summary>Returns an `System.Collections.IEnumerator` that can be used to iterate this collection.</summary>
    /// <returns>An `System.Collections.IEnumerator` that can be used to iterate this collection.</returns>
    public IEnumerator GetEnumerator();

    /// <summary>Returns the index of the first occurrence of a given value in a range of this collection.</summary>
    /// <param name="value">The object to locate in the collection.</param>
    /// <returns>The index of the first occurrence of value within the entire collection, if found; otherwise, the lower bound of the collection minus 1.</returns>
    public int IndexOf(DesignerOptionCollection value);

    /// <summary>Displays a dialog box user interface (UI) with which the user can configure the options in this `System.ComponentModel.Design.DesignerOptionService.DesignerOptionCollection`.</summary>
    /// <returns>`true` if the dialog box can be displayed; otherwise, `false`.</returns>
    public bool ShowDialog();
  }
}
