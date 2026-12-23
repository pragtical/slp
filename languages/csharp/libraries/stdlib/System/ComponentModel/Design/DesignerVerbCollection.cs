using System.ComponentModel.Design;

/// <summary>Represents a collection of `System.ComponentModel.Design.DesignerVerb` objects.</summary>
public class DesignerVerbCollection : CollectionBase {

  /// <summary>Gets or sets the `System.ComponentModel.Design.DesignerVerb` at the specified index.</summary>
  /// <param name="index">The index at which to get or set the `System.ComponentModel.Design.DesignerVerb`.</param>
  /// <returns>A `System.ComponentModel.Design.DesignerVerb` at each valid index in the collection.</returns>
  public DesignerVerb Item { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerVerbCollection` class.</summary>
  public DesignerVerbCollection();

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerVerbCollection` class using the specified array of `System.ComponentModel.Design.DesignerVerb` objects.</summary>
  /// <param name="value">A `System.ComponentModel.Design.DesignerVerb` array that indicates the verbs to contain within the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public DesignerVerbCollection(DesignerVerb[] value);

  /// <summary>Adds the specified `System.ComponentModel.Design.DesignerVerb` to the collection.</summary>
  /// <param name="value">The `System.ComponentModel.Design.DesignerVerb` to add to the collection.</param>
  /// <returns>The index in the collection at which the verb was added.</returns>
  public int Add(DesignerVerb value);

  /// <summary>Adds the specified collection of designer verbs to the collection.</summary>
  /// <param name="value">A `System.ComponentModel.Design.DesignerVerbCollection` to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void AddRange(DesignerVerbCollection value);

  /// <summary>Adds the specified set of designer verbs to the collection.</summary>
  /// <param name="value">An array of `System.ComponentModel.Design.DesignerVerb` objects to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  public void AddRange(DesignerVerb[] value);

  /// <summary>Gets a value indicating whether the specified `System.ComponentModel.Design.DesignerVerb` exists in the collection.</summary>
  /// <param name="value">The `System.ComponentModel.Design.DesignerVerb` to search for in the collection.</param>
  /// <returns>`true` if the specified object exists in the collection; otherwise, `false`.</returns>
  public bool Contains(DesignerVerb value);

  /// <summary>Copies the collection members to the specified `System.ComponentModel.Design.DesignerVerb` array beginning at the specified destination index.</summary>
  /// <param name="array">The array to copy collection members to.</param>
  /// <param name="index">The destination index to begin copying to.</param>
  public void CopyTo(DesignerVerb[] array, int index);

  /// <summary>Gets the index of the specified `System.ComponentModel.Design.DesignerVerb`.</summary>
  /// <param name="value">The `System.ComponentModel.Design.DesignerVerb` whose index to get in the collection.</param>
  /// <returns>The index of the specified object if it is found in the list; otherwise, -1.</returns>
  public int IndexOf(DesignerVerb value);

  /// <summary>Inserts the specified `System.ComponentModel.Design.DesignerVerb` at the specified index.</summary>
  /// <param name="index">The index in the collection at which to insert the verb.</param>
  /// <param name="value">The `System.ComponentModel.Design.DesignerVerb` to insert in the collection.</param>
  public void Insert(int index, DesignerVerb value);

  /// <summary>Removes the specified `System.ComponentModel.Design.DesignerVerb` from the collection.</summary>
  /// <param name="value">The `System.ComponentModel.Design.DesignerVerb` to remove from the collection.</param>
  public void Remove(DesignerVerb value);
}
