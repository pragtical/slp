using System.Security.Principal;

/// <summary>Represents a generic user.</summary>
public class GenericIdentity : ClaimsIdentity {

  /// <summary>Gets the type of authentication used to identify the user.</summary>
  /// <returns>The type of authentication used to identify the user.</returns>
  public string AuthenticationType { get; }

  /// <summary>Gets all claims for the user represented by this generic identity.</summary>
  /// <returns>A collection of claims for this `System.Security.Principal.GenericIdentity` object.</returns>
  public IEnumerable<Claim> Claims { get; }

  /// <summary>Gets a value indicating whether the user has been authenticated.</summary>
  /// <returns>`true` if the user has been authenticated; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets the user's name.</summary>
  /// <returns>The name of the user on whose behalf the code is being run.</returns>
  public string Name { get; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.GenericIdentity` class representing the user with the specified name.</summary>
  /// <param name="name">The name of the user on whose behalf the code is running.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  public GenericIdentity(string name);

  /// <summary>Initializes a new instance of the `System.Security.Principal.GenericIdentity` class representing the user with the specified name and authentication type.</summary>
  /// <param name="name">The name of the user on whose behalf the code is running.</param>
  /// <param name="type">The type of authentication used to identify the user.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`. -or- The `type` parameter is `null`.</exception>
  public GenericIdentity(string name, string type);

  /// <summary>Creates a new object that is a copy of the current instance.</summary>
  /// <returns>A copy of the current instance.</returns>
  public ClaimsIdentity Clone();
}
