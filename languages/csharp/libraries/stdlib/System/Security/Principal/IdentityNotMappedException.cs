using System.Security.Principal;

/// <summary>Represents an exception for a principal whose identity could not be mapped to a known identity.</summary>
public class IdentityNotMappedException : SystemException {

  /// <summary>Represents the collection of unmapped identities for an `System.Security.Principal.IdentityNotMappedException` exception.</summary>
  /// <returns>The collection of unmapped identities.</returns>
  public IdentityReferenceCollection UnmappedIdentities { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.IdentityNotMappedException` class.</summary>
  public IdentityNotMappedException();

  /// <summary>Initializes a new instance of the `System.Security.Principal.IdentityNotMappedException` class by using the specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public IdentityNotMappedException(string message);

  /// <summary>Initializes a new instance of the `System.Security.Principal.IdentityNotMappedException` class by using the specified error message and inner exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If `inner` is not null, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public IdentityNotMappedException(string message, Exception inner);

  /// <summary>Gets serialization information with the data needed to create an instance of this `System.Security.Principal.IdentityNotMappedException` object.</summary>
  /// <param name="serializationInfo">The object that holds the serialized object data about the exception being thrown.</param>
  /// <param name="streamingContext">The object that contains contextual information about the source or destination.</param>
  public void GetObjectData(SerializationInfo serializationInfo, StreamingContext streamingContext);
}
