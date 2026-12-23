using System;

/// <summary>Represents a weak reference, which references an object while still allowing that object to be reclaimed by garbage collection.</summary>
public class WeakReference {

  /// <summary>Gets an indication whether the object referenced by the current `System.WeakReference` object has been garbage collected.</summary>
  /// <returns>`true` if the object referenced by the current `System.WeakReference` object has not been garbage collected and is still accessible; otherwise, `false`.</returns>
  public bool IsAlive { get; }

  /// <summary>Gets or sets the object (the target) referenced by the current `System.WeakReference` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The reference to the target object is invalid. This exception can be thrown while setting this property if the value is a null reference or if the object has been finalized during the set operation.</exception>
  /// <returns>`null` if the object referenced by the current `System.WeakReference` object has been garbage collected; otherwise, a reference to the object referenced by the current `System.WeakReference` object.</returns>
  public object Target { get; set; }

  /// <summary>Gets an indication whether the object referenced by the current `System.WeakReference` object is tracked after it is finalized.</summary>
  /// <returns>`true` if the object the current `System.WeakReference` object refers to is tracked after finalization; or `false` if the object is only tracked until finalization.</returns>
  public bool TrackResurrection { get; }

  /// <summary>Initializes a new instance of the `System.WeakReference` class, referencing the specified object.</summary>
  /// <param name="target">The object to track or `null`.</param>
  public WeakReference(object target);

  /// <summary>Initializes a new instance of the `System.WeakReference` class, referencing the specified object and using the specified resurrection tracking.</summary>
  /// <param name="target">An object to track.</param>
  /// <param name="trackResurrection">Indicates when to stop tracking the object. If `true`, the object is tracked after finalization; if `false`, the object is only tracked until finalization.</param>
  public WeakReference(object target, bool trackResurrection);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` object with all the data needed to serialize the current `System.WeakReference` object.</summary>
  /// <param name="info">An object that holds all the data needed to serialize or deserialize the current `System.WeakReference` object.</param>
  /// <param name="context">(Reserved) The location where serialized data is stored and retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
