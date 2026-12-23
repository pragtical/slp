using System.Runtime.Serialization;

/// <summary>Keeps track of objects as they are deserialized.</summary>
public class ObjectManager {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.ObjectManager` class.</summary>
  /// <param name="selector">The surrogate selector to use. The `System.Runtime.Serialization.ISurrogateSelector` determines the correct surrogate to use when deserializing objects of a given type. At deserialization time, the surrogate selector creates a new instance of the object from the information transmitted on the stream.</param>
  /// <param name="context">The streaming context. The `System.Runtime.Serialization.StreamingContext` is not used by `ObjectManager`, but is passed as a parameter to any objects implementing `System.Runtime.Serialization.ISerializable` or having a `System.Runtime.Serialization.ISerializationSurrogate`. These objects can take specific actions depending on the source of the information to deserialize.</param>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public ObjectManager(ISurrogateSelector selector, StreamingContext context);

  /// <summary>Performs all the recorded fixups.</summary>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A fixup was not successfully completed.</exception>
  public void DoFixups();

  /// <summary>Returns the object with the specified object ID.</summary>
  /// <param name="objectID">The ID of the requested object.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `objectID` parameter is less than or equal to zero.</exception>
  /// <returns>The object with the specified object ID if it has been previously stored or `null` if no such object has been registered.</returns>
  public object GetObject(long objectID);

  /// <summary>Raises the deserialization event to any registered object that implements `System.Runtime.Serialization.IDeserializationCallback`.</summary>
  public void RaiseDeserializationEvent();

  /// <summary>Invokes the method marked with the `System.Runtime.Serialization.OnDeserializingAttribute`.</summary>
  /// <param name="obj">The instance of the type that contains the method to be invoked.</param>
  public void RaiseOnDeserializingEvent(object obj);

  /// <summary>Records a fixup for one element in an array.</summary>
  /// <param name="arrayToBeFixed">The ID of the array used to record a fixup.</param>
  /// <param name="index">The index within `arrayFixup` that a fixup is requested for.</param>
  /// <param name="objectRequired">The ID of the object that the current array element will point to after fixup is completed.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `arrayToBeFixed` or `objectRequired` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `index` parameter is `null`.</exception>
  public void RecordArrayElementFixup(long arrayToBeFixed, int index, long objectRequired);

  /// <summary>Records fixups for the specified elements in an array, to be executed later.</summary>
  /// <param name="arrayToBeFixed">The ID of the array used to record a fixup.</param>
  /// <param name="indices">The indexes within the multidimensional array that a fixup is requested for.</param>
  /// <param name="objectRequired">The ID of the object the array elements will point to after fixup is completed.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `arrayToBeFixed` or `objectRequired` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `indices` parameter is `null`.</exception>
  public void RecordArrayElementFixup(long arrayToBeFixed, int[] indices, long objectRequired);

  /// <summary>Records a fixup for an object member, to be executed later.</summary>
  /// <param name="objectToBeFixed">The ID of the object that needs the reference to `objectRequired`.</param>
  /// <param name="memberName">The member name of `objectToBeFixed` where the fixup will be performed.</param>
  /// <param name="objectRequired">The ID of the object required by `objectToBeFixed`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`objectToBeFixed` or `objectRequired` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `memberName` parameter is `null`.</exception>
  public void RecordDelayedFixup(long objectToBeFixed, string memberName, long objectRequired);

  /// <summary>Records a fixup for a member of an object, to be executed later.</summary>
  /// <param name="objectToBeFixed">The ID of the object that needs the reference to the `objectRequired` object.</param>
  /// <param name="member">The member of `objectToBeFixed` where the fixup will be performed.</param>
  /// <param name="objectRequired">The ID of the object required by `objectToBeFixed`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `objectToBeFixed` or `objectRequired` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `member` parameter is `null`.</exception>
  public void RecordFixup(long objectToBeFixed, MemberInfo member, long objectRequired);

  /// <summary>Registers an object as it is deserialized, associating it with `objectID`.</summary>
  /// <param name="obj">The object to register.</param>
  /// <param name="objectID">The ID of the object to register.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `objectID` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `objectID` has already been registered for an object other than `obj`.</exception>
  public void RegisterObject(object obj, long objectID);

  /// <summary>Registers an object as it is deserialized, associating it with `objectID`, and recording the `System.Runtime.Serialization.SerializationInfo` used with it.</summary>
  /// <param name="obj">The object to register.</param>
  /// <param name="objectID">The ID of the object to register.</param>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` used if `obj` implements `System.Runtime.Serialization.ISerializable` or has a `System.Runtime.Serialization.ISerializationSurrogate`. `info` will be completed with any required fixup information and then passed to the required object when that object is completed.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `objectID` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `objectID` has already been registered for an object other than `obj`.</exception>
  public void RegisterObject(object obj, long objectID, SerializationInfo info);

  /// <summary>Registers a member of an object as it is deserialized, associating it with `objectID`, and recording the `System.Runtime.Serialization.SerializationInfo`.</summary>
  /// <param name="obj">The object to register.</param>
  /// <param name="objectID">The ID of the object to register.</param>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` used if `obj` implements `System.Runtime.Serialization.ISerializable` or has a `System.Runtime.Serialization.ISerializationSurrogate`. `info` will be completed with any required fixup information and then passed to the required object when that object is completed.</param>
  /// <param name="idOfContainingObj">The ID of the object that contains `obj`. This parameter is required only if `obj` is a value type.</param>
  /// <param name="member">The field in the containing object where `obj` exists. This parameter has meaning only if `obj` is a value type.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `objectID` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `objectID` has already been registered for an object other than `obj`, or `member` is not a `System.Reflection.FieldInfo` and `member` is not `null`.</exception>
  public void RegisterObject(object obj, long objectID, SerializationInfo info, long idOfContainingObj, MemberInfo member);

  /// <summary>Registers a member of an array contained in an object while it is deserialized, associating it with `objectID`, and recording the `System.Runtime.Serialization.SerializationInfo`.</summary>
  /// <param name="obj">The object to register.</param>
  /// <param name="objectID">The ID of the object to register.</param>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` used if `obj` implements `System.Runtime.Serialization.ISerializable` or has a `System.Runtime.Serialization.ISerializationSurrogate`. `info` will be completed with any required fixup information and then passed to the required object when that object is completed.</param>
  /// <param name="idOfContainingObj">The ID of the object that contains `obj`. This parameter is required only if `obj` is a value type.</param>
  /// <param name="member">The field in the containing object where `obj` exists. This parameter has meaning only if `obj` is a value type.</param>
  /// <param name="arrayIndex">If `obj` is a `System.ValueType` and a member of an array, `arrayIndex` contains the index within that array where `obj` exists. `arrayIndex` is ignored if `obj` is not both a `System.ValueType` and a member of an array.</param>
  /// <exception cref="T:System.ArgumentNullException">The `obj` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `objectID` parameter is less than or equal to zero.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `objectID` has already been registered for an object other than `obj`, or `member` is not a `System.Reflection.FieldInfo` and `member` isn't `null`.</exception>
  public void RegisterObject(object obj, long objectID, SerializationInfo info, long idOfContainingObj, MemberInfo member, int[] arrayIndex);
}
