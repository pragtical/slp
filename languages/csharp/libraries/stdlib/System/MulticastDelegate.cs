using System;

/// <summary>Represents a multicast delegate; that is, a delegate that can have more than one element in its invocation list.</summary>
public class MulticastDelegate : Delegate {

  /// <summary>Determines whether this multicast delegate and the specified object are equal.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <returns>`true` if `obj` and this instance have the same invocation lists; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Populates a `System.Runtime.Serialization.SerializationInfo` object with all the data needed to serialize this instance.</summary>
  /// <param name="info">An object that holds all the data needed to serialize or deserialize this instance.</param>
  /// <param name="context">(Reserved) The location where serialized data is stored and retrieved.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">A serialization error occurred.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
