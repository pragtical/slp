using System.Security.Claims;

/// <summary>Represents a claim.</summary>
public class Claim {

  /// <summary>Gets the issuer of the claim.</summary>
  /// <returns>A name that refers to the issuer of the claim.</returns>
  public string Issuer { get; }

  /// <summary>Gets the original issuer of the claim.</summary>
  /// <returns>A name that refers to the original issuer of the claim.</returns>
  public string OriginalIssuer { get; }

  /// <summary>Gets a dictionary that contains additional properties associated with this claim.</summary>
  /// <returns>A dictionary that contains additional properties associated with the claim. The properties are represented as name-value pairs.</returns>
  public IDictionary<string,string> Properties { get; }

  /// <summary>Gets the subject of the claim.</summary>
  /// <returns>The subject of the claim.</returns>
  public ClaimsIdentity Subject { get; }

  /// <summary>Gets the claim type of the claim.</summary>
  /// <returns>The claim type.</returns>
  public string Type { get; }

  /// <summary>Gets the value of the claim.</summary>
  /// <returns>The claim value.</returns>
  public string Value { get; }

  /// <summary>Gets the value type of the claim.</summary>
  /// <returns>The claim value type.</returns>
  public string ValueType { get; }

  /// <summary>Initializes an instance of `System.Security.Claims.Claim` with the specified `System.IO.BinaryReader`.</summary>
  /// <param name="reader">A `System.IO.BinaryReader` pointing to a `System.Security.Claims.Claim`.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public Claim(BinaryReader reader);

  /// <summary>Initializes a new instance of the `System.Security.Claims.Claim` class with the specified reader and subject.</summary>
  /// <param name="reader">The binary reader.</param>
  /// <param name="subject">The subject that this claim describes.</param>
  /// <exception cref="T:System.ArgumentNullException">`reader` is `null`.</exception>
  public Claim(BinaryReader reader, ClaimsIdentity subject);

  /// <summary>Initializes a new instance of the `System.Security.Claims.Claim` class with the specified claim type, and value.</summary>
  /// <param name="type">The claim type.</param>
  /// <param name="value">The claim value.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  public Claim(string type, string value);

  /// <summary>Initializes a new instance of the `System.Security.Claims.Claim` class with the specified claim type, value, and value type.</summary>
  /// <param name="type">The claim type.</param>
  /// <param name="value">The claim value.</param>
  /// <param name="valueType">The claim value type. If this parameter is `null`, then `System.Security.Claims.ClaimValueTypes.String` is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  public Claim(string type, string value, string valueType);

  /// <summary>Initializes a new instance of the `System.Security.Claims.Claim` class with the specified claim type, value, value type, and issuer.</summary>
  /// <param name="type">The claim type.</param>
  /// <param name="value">The claim value.</param>
  /// <param name="valueType">The claim value type. If this parameter is `null`, then `System.Security.Claims.ClaimValueTypes.String` is used.</param>
  /// <param name="issuer">The claim issuer. If this parameter is empty or `null`, then `System.Security.Claims.ClaimsIdentity.DefaultIssuer` is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  public Claim(string type, string value, string valueType, string issuer);

  /// <summary>Initializes a new instance of the `System.Security.Claims.Claim` class with the specified claim type, value, value type, issuer, and original issuer.</summary>
  /// <param name="type">The claim type.</param>
  /// <param name="value">The claim value.</param>
  /// <param name="valueType">The claim value type. If this parameter is `null`, then `System.Security.Claims.ClaimValueTypes.String` is used.</param>
  /// <param name="issuer">The claim issuer. If this parameter is empty or `null`, then `System.Security.Claims.ClaimsIdentity.DefaultIssuer` is used.</param>
  /// <param name="originalIssuer">The original issuer of the claim. If this parameter is empty or `null`, then the `System.Security.Claims.Claim.OriginalIssuer` property is set to the value of the `System.Security.Claims.Claim.Issuer` property.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  public Claim(string type, string value, string valueType, string issuer, string originalIssuer);

  /// <summary>Initializes a new instance of the `System.Security.Claims.Claim` class with the specified claim type, value, value type, issuer, original issuer and subject.</summary>
  /// <param name="type">The claim type.</param>
  /// <param name="value">The claim value.</param>
  /// <param name="valueType">The claim value type. If this parameter is `null`, then `System.Security.Claims.ClaimValueTypes.String` is used.</param>
  /// <param name="issuer">The claim issuer. If this parameter is empty or `null`, then `System.Security.Claims.ClaimsIdentity.DefaultIssuer` is used.</param>
  /// <param name="originalIssuer">The original issuer of the claim. If this parameter is empty or `null`, then the `System.Security.Claims.Claim.OriginalIssuer` property is set to the value of the `System.Security.Claims.Claim.Issuer` property.</param>
  /// <param name="subject">The subject that this claim describes.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` or `value` is `null`.</exception>
  public Claim(string type, string value, string valueType, string issuer, string originalIssuer, ClaimsIdentity subject);

  /// <summary>Returns a new `System.Security.Claims.Claim` object copied from this object. The new claim does not have a subject.</summary>
  /// <returns>The new claim object.</returns>
  public Claim Clone();

  /// <summary>Returns a new `System.Security.Claims.Claim` object copied from this object. The subject of the new claim is set to the specified ClaimsIdentity.</summary>
  /// <param name="identity">The intended subject of the new claim.</param>
  /// <returns>The new claim object.</returns>
  public Claim Clone(ClaimsIdentity identity);

  /// <summary>Returns a string representation of this `System.Security.Claims.Claim` object.</summary>
  /// <returns>The string representation of this `System.Security.Claims.Claim` object.</returns>
  public string ToString();

  /// <summary>Writes this `System.Security.Claims.Claim` to the writer.</summary>
  /// <param name="writer">The writer to use for data storage.</param>
  /// <exception cref="T:System.ArgumentNullException">`writer` is `null`.</exception>
  public void WriteTo(BinaryWriter writer);
}
