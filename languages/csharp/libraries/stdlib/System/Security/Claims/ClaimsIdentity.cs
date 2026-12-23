using System.Security.Claims;

/// <summary>Represents a claims-based identity.</summary>
public class ClaimsIdentity {

  /// <summary>The default issuer; "LOCAL AUTHORITY".</summary>
  public const string DefaultIssuer;

  /// <summary>The default name claim type; `System.Security.Claims.ClaimTypes.Name`.</summary>
  public const string DefaultNameClaimType;

  /// <summary>The default role claim type; `System.Security.Claims.ClaimTypes.Role`.</summary>
  public const string DefaultRoleClaimType;

  /// <summary>Gets or sets the identity of the calling party that was granted delegation rights.</summary>
  /// <exception cref="T:System.InvalidOperationException">An attempt was made to set the property to the current instance. -or- `value` results in a circular reference back to `this`.</exception>
  /// <returns>The calling party that was granted delegation rights.</returns>
  public ClaimsIdentity Actor { get; set; }

  /// <summary>Gets the authentication type.</summary>
  /// <returns>The authentication type.</returns>
  public string AuthenticationType { get; }

  /// <summary>Gets or sets the token that was used to create this claims identity.</summary>
  /// <returns>The bootstrap context.</returns>
  public object BootstrapContext { get; set; }

  /// <summary>Gets the claims associated with this claims identity.</summary>
  /// <returns>The collection of claims associated with this claims identity.</returns>
  public IEnumerable<Claim> Claims { get; }

  /// <summary>Gets a value that indicates whether the identity has been authenticated.</summary>
  /// <returns>`true` if the identity has been authenticated; otherwise, `false`.</returns>
  public bool IsAuthenticated { get; }

  /// <summary>Gets or sets the label for this claims identity.</summary>
  /// <returns>The label.</returns>
  public string Label { get; set; }

  /// <summary>Gets the name of this claims identity.</summary>
  /// <returns>The name or `null`.</returns>
  public string Name { get; }

  /// <summary>Gets the claim type that is used to determine which claims provide the value for the `System.Security.Claims.ClaimsIdentity.Name` property of this claims identity.</summary>
  /// <returns>The name claim type.</returns>
  public string NameClaimType { get; }

  /// <summary>Gets the claim type that will be interpreted as a .NET role among the claims in this claims identity.</summary>
  /// <returns>The role claim type.</returns>
  public string RoleClaimType { get; }

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class with an empty claims collection.</summary>
  public ClaimsIdentity();

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class using an enumerated collection of `System.Security.Claims.Claim` objects.</summary>
  /// <param name="claims">The claims with which to populate the claims identity.</param>
  public ClaimsIdentity(IEnumerable<Claim> claims);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class with the specified claims and authentication type.</summary>
  /// <param name="claims">The claims with which to populate the claims identity.</param>
  /// <param name="authenticationType">The type of authentication used.</param>
  public ClaimsIdentity(IEnumerable<Claim> claims, string authenticationType);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class with the specified claims, authentication type, name claim type, and role claim type.</summary>
  /// <param name="claims">The claims with which to populate the claims identity.</param>
  /// <param name="authenticationType">The type of authentication used.</param>
  /// <param name="nameType">The claim type to use for name claims.</param>
  /// <param name="roleType">The claim type to use for role claims.</param>
  public ClaimsIdentity(IEnumerable<Claim> claims, string authenticationType, string nameType, string roleType);

  /// <summary>Initializes an instance of `System.Security.Claims.ClaimsIdentity` with the specified `System.IO.BinaryReader`.</summary>
  /// <param name="reader">A `System.IO.BinaryReader` pointing to a `System.Security.Claims.ClaimsIdentity`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public ClaimsIdentity(BinaryReader reader);

  /// <summary>Initializes an instance of `System.Security.Claims.ClaimsIdentity` with the specified `System.IO.BinaryReader`.</summary>
  /// <param name="reader">A `System.IO.BinaryReader` pointing to a `System.Security.Claims.ClaimsIdentity`.</param>
  /// <param name="stringComparison">The string comparison to use when comparing claim types.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`stringComparison` is out of range or a not supported value.</exception>
  public ClaimsIdentity(BinaryReader reader, StringComparison stringComparison);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class using the name and authentication type from the specified `System.Security.Principal.IIdentity`.</summary>
  /// <param name="identity">The identity from which to base the new claims identity.</param>
  public ClaimsIdentity(IIdentity identity);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class using the specified claims and the specified `System.Security.Principal.IIdentity`.</summary>
  /// <param name="identity">The identity from which to base the new claims identity.</param>
  /// <param name="claims">The claims with which to populate the claims identity.</param>
  public ClaimsIdentity(IIdentity identity, IEnumerable<Claim> claims);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class from the specified `System.Security.Principal.IIdentity` using the specified claims, authentication type, name claim type, and role claim type.</summary>
  /// <param name="identity">The identity from which to base the new claims identity.</param>
  /// <param name="claims">The claims with which to populate the new claims identity.</param>
  /// <param name="authenticationType">The type of authentication used.</param>
  /// <param name="nameType">The claim type to use for name claims.</param>
  /// <param name="roleType">The claim type to use for role claims.</param>
  /// <exception cref="T:System.InvalidOperationException">`identity` is a `System.Security.Claims.ClaimsIdentity` and `System.Security.Claims.ClaimsIdentity.Actor` results in a circular reference back to `this`.</exception>
  public ClaimsIdentity(IIdentity identity, IEnumerable<Claim> claims, string authenticationType, string nameType, string roleType);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class.</summary>
  /// <param name="identity">The identity from which to base the new claims identity.</param>
  /// <param name="claims">The claims with which to populate the claims identity.</param>
  /// <param name="authenticationType">The type of authentication used.</param>
  /// <param name="nameType">The claim type to use for name claims.</param>
  /// <param name="roleType">The claim type to use for role claims.</param>
  /// <param name="stringComparison">The string comparison to use when comparing claim types.</param>
  /// <exception cref="T:System.ArgumentException">`stringComparison` is out of range or a not supported value.</exception>
  /// <exception cref="T:System.InvalidOperationException">`identity` is a `System.Security.Claims.ClaimsIdentity` and `System.Security.Claims.ClaimsIdentity.Actor` results in a circular reference back to `this`.</exception>
  public ClaimsIdentity(IIdentity identity = default, IEnumerable<Claim> claims = default, string authenticationType = default, string nameType = default, string roleType = default, StringComparison stringComparison = 5);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class with an empty claims collection and the specified authentication type.</summary>
  /// <param name="authenticationType">The type of authentication used.</param>
  public ClaimsIdentity(string authenticationType);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsIdentity` class with the specified authentication type, name claim type, and role claim type.</summary>
  /// <param name="authenticationType">The type of authentication used.</param>
  /// <param name="nameType">The claim type to use for name claims.</param>
  /// <param name="roleType">The claim type to use for role claims.</param>
  public ClaimsIdentity(string authenticationType, string nameType, string roleType);

  /// <summary>Adds a single claim to this claims identity.</summary>
  /// <param name="claim">The claim to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`claim` is `null`.</exception>
  public void AddClaim(Claim claim);

  /// <summary>Adds a list of claims to this claims identity.</summary>
  /// <param name="claims">The claims to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`claims` is `null`.</exception>
  public void AddClaims(IEnumerable<Claim> claims);

  /// <summary>Returns a new `System.Security.Claims.ClaimsIdentity` copied from this claims identity.</summary>
  /// <returns>A copy of the current instance.</returns>
  public ClaimsIdentity Clone();

  /// <summary>Retrieves all of the claims that are matched by the specified predicate.</summary>
  /// <param name="match">The function that performs the matching logic.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The matching claims. The list is read-only.</returns>
  public IEnumerable<Claim> FindAll(Predicate<Claim> match);

  /// <summary>Retrieves all of the claims that have the specified claim type.</summary>
  /// <param name="type">The claim type against which to match claims.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>The matching claims. The list is read-only.</returns>
  public IEnumerable<Claim> FindAll(string type);

  /// <summary>Retrieves the first claim that is matched by the specified predicate.</summary>
  /// <param name="match">The function that performs the matching logic.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The first matching claim or `null` if no match is found.</returns>
  public Claim FindFirst(Predicate<Claim> match);

  /// <summary>Retrieves the first claim with the specified claim type.</summary>
  /// <param name="type">The claim type to match.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>The first matching claim or `null` if no match is found.</returns>
  public Claim FindFirst(string type);

  /// <summary>Determines whether this claims identity has a claim that is matched by the specified predicate.</summary>
  /// <param name="match">The function that performs the matching logic.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>`true` if a matching claim exists; otherwise, `false`.</returns>
  public bool HasClaim(Predicate<Claim> match);

  /// <summary>Determines whether this claims identity has a claim with the specified claim type and value.</summary>
  /// <param name="type">The type of the claim to match.</param>
  /// <param name="value">The value of the claim to match.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  /// <returns>`true` if a match is found; otherwise, `false`.</returns>
  public bool HasClaim(string type, string value);

  /// <summary>Attempts to remove a claim from the claims identity.</summary>
  /// <param name="claim">The claim to remove.</param>
  /// <exception cref="T:System.InvalidOperationException">The claim cannot be removed.</exception>
  public void RemoveClaim(Claim claim);

  /// <summary>Attempts to remove a claim from the claims identity.</summary>
  /// <param name="claim">The claim to remove.</param>
  /// <returns>`true` if the claim was successfully removed; otherwise, `false`.</returns>
  public bool TryRemoveClaim(Claim claim);

  /// <summary>Serializes using a `System.IO.BinaryWriter`.</summary>
  /// <param name="writer">The writer to use for data storage.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public void WriteTo(BinaryWriter writer);
}
