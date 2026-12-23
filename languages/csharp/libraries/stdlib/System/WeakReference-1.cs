using System;

/// <summary>Represents a typed weak reference, which references an object while still allowing that object to be reclaimed by garbage collection.</summary>
public class WeakReference<T> {

  /// <summary>Initializes a new instance of the `System.WeakReference` class that references the specified object.</summary>
  /// <param name="target">The object to reference, or `null`.</param>
  public WeakReference(T target);

  /// <summary>Initializes a new instance of the `System.WeakReference` class that references the specified object and uses the specified resurrection tracking.</summary>
  /// <param name="target">The object to reference, or `null`.</param>
  /// <param name="trackResurrection">`true` to track the object after finalization; `false` to track the object only until finalization.</param>
  public WeakReference(T target, bool trackResurrection);

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` object with all the data necessary to serialize the current `System.WeakReference` object.</summary>
  /// <param name="info">An object that holds all the data necessary to serialize or deserialize the current `System.WeakReference` object.</param>
  /// <param name="context">The location where serialized data is stored and retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Sets the target object that is referenced by this `System.WeakReference` object.</summary>
  /// <param name="target">The new target object.</param>
  public void SetTarget(T target);

  /// <summary>Tries to retrieve the target object that is referenced by the current `System.WeakReference` object.</summary>
  /// <param name="target">When this method returns, contains the target object, if it is available. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if the target was retrieved; otherwise, `false`.</returns>
  public bool TryGetTarget(out T target);
}
