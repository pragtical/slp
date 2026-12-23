using System.Security.Claims;

/// <summary>An `System.Security.Principal.IPrincipal` implementation that supports multiple claims-based identities.</summary>
public class ClaimsPrincipal {

  /// <summary>Gets a collection that contains all of the claims from all of the claims identities associated with this claims principal.</summary>
  /// <returns>The claims associated with this principal.</returns>
  public IEnumerable<Claim> Claims { get; }

  /// <summary>Gets or sets the delegate used to select the claims principal returned by the `System.Security.Claims.ClaimsPrincipal.Current` property.</summary>
  /// <returns>The delegate. The default is `null`.</returns>
  public static Func<ClaimsPrincipal> ClaimsPrincipalSelector { get; set; }

  /// <summary>Gets the current claims principal.</summary>
  /// <returns>The current claims principal.</returns>
  public static ClaimsPrincipal Current { get; }

  /// <summary>Gets a collection that contains all of the claims identities associated with this claims principal.</summary>
  /// <returns>The collection of claims identities.</returns>
  public IEnumerable<ClaimsIdentity> Identities { get; }

  /// <summary>Gets the primary claims identity associated with this claims principal.</summary>
  /// <returns>The primary claims identity associated with this claims principal.</returns>
  public IIdentity Identity { get; }

  /// <summary>Gets or sets the delegate used to select the claims identity returned by the `System.Security.Claims.ClaimsPrincipal.Identity` property.</summary>
  /// <returns>The delegate. The default is `null`.</returns>
  public static Func<IEnumerable<ClaimsIdentity>,ClaimsIdentity> PrimaryIdentitySelector { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsPrincipal` class.</summary>
  public ClaimsPrincipal();

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsPrincipal` class using the specified claims identities.</summary>
  /// <param name="identities">The identities from which to initialize the new claims principal.</param>
  /// <exception cref="T:System.ArgumentNullException">`identities` is `null`.</exception>
  public ClaimsPrincipal(IEnumerable<ClaimsIdentity> identities);

  /// <summary>Initializes an instance of `System.Security.Claims.ClaimsPrincipal` with the specified `System.IO.BinaryReader`.</summary>
  /// <param name="reader">A `System.IO.BinaryReader` pointing to a `System.Security.Claims.ClaimsPrincipal`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public ClaimsPrincipal(BinaryReader reader);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsPrincipal` class from the specified identity.</summary>
  /// <param name="identity">The identity from which to initialize the new claims principal.</param>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`.</exception>
  public ClaimsPrincipal(IIdentity identity);

  /// <summary>Initializes a new instance of the `System.Security.Claims.ClaimsPrincipal` class from the specified principal.</summary>
  /// <param name="principal">The principal from which to initialize the new claims principal.</param>
  /// <exception cref="T:System.ArgumentNullException">`principal` is `null`.</exception>
  public ClaimsPrincipal(IPrincipal principal);

  /// <summary>Adds the specified claims identities to this claims principal.</summary>
  /// <param name="identities">The claims identities to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`identities` is `null`.</exception>
  public void AddIdentities(IEnumerable<ClaimsIdentity> identities);

  /// <summary>Adds the specified claims identity to this claims principal.</summary>
  /// <param name="identity">The claims identity to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`.</exception>
  public void AddIdentity(ClaimsIdentity identity);

  /// <summary>Returns a copy of this instance.</summary>
  /// <returns>A new copy of the `System.Security.Claims.ClaimsPrincipal` object.</returns>
  public ClaimsPrincipal Clone();

  /// <summary>Retrieves all of the claims that are matched by the specified predicate.</summary>
  /// <param name="match">The function that performs the matching logic.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>The matching claims.</returns>
  public IEnumerable<Claim> FindAll(Predicate<Claim> match);

  /// <summary>Retrieves all or the claims that have the specified claim type.</summary>
  /// <param name="type">The claim type against which to match claims.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>The matching claims.</returns>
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

  /// <summary>Determines whether any of the claims identities associated with this claims principal contains a claim that is matched by the specified predicate.</summary>
  /// <param name="match">The function that performs the matching logic.</param>
  /// <exception cref="T:System.ArgumentNullException">`match` is `null`.</exception>
  /// <returns>`true` if a matching claim exists; otherwise, `false`.</returns>
  public bool HasClaim(Predicate<Claim> match);

  /// <summary>Determines whether any of the claims identities associated with this claims principal contains a claim with the specified claim type and value.</summary>
  /// <param name="type">The type of the claim to match.</param>
  /// <param name="value">The value of the claim to match.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  /// <returns>`true` if a matching claim exists; otherwise, `false`.</returns>
  public bool HasClaim(string type, string value);

  /// <summary>Returns a value that indicates whether the entity (user) represented by this claims principal is in the specified role.</summary>
  /// <param name="role">The role for which to check.</param>
  /// <returns>`true` if claims principal is in the specified role; otherwise, `false`.</returns>
  public bool IsInRole(string role);

  /// <summary>Serializes using a `System.IO.BinaryWriter`.</summary>
  /// <param name="writer">The writer to use for data storage.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public void WriteTo(BinaryWriter writer);
}
