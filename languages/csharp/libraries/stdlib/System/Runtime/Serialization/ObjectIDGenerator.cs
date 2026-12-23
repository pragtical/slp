using System.Runtime.Serialization;

/// <summary>Generates IDs for objects.</summary>
public class ObjectIDGenerator {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.ObjectIDGenerator` class.</summary>
  public ObjectIDGenerator();

  /// <summary>Returns the ID for the specified object, generating a new ID if the specified object has not already been identified by the `System.Runtime.Serialization.ObjectIDGenerator`.</summary>
  /// <param name="obj">The object you want an ID for.</param>
  /// <param name="firstTime">`true` if `obj` was not previously known to the `System.Runtime.Serialization.ObjectIDGenerator`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.Runtime.Serialization.ObjectIDGenerator` has been asked to keep track of too many objects.</exception>
  /// <returns>The object's ID is used for serialization. `firstTime` is set to `true` if this is the first time the object has been identified; otherwise, it is set to `false`.</returns>
  public long GetId(object obj, out bool firstTime);

  /// <summary>Determines whether an object has already been assigned an ID.</summary>
  /// <param name="obj">The object you are asking for.</param>
  /// <param name="firstTime">`true` if `obj` was not previously known to the `System.Runtime.Serialization.ObjectIDGenerator`; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <returns>The object ID of `obj` if previously known to the `System.Runtime.Serialization.ObjectIDGenerator`; otherwise, zero.</returns>
  public long HasId(object obj, out bool firstTime);
}
