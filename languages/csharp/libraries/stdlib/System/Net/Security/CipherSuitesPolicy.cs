using System.Net.Security;

/// <summary>Specifies allowed cipher suites.</summary>
public class CipherSuitesPolicy {

  /// <summary>Gets a subset of valid cipher suites passed into `System.Net.Security.CipherSuitesPolicy.#ctor(System.Collections.Generic.IEnumerable{System.Net.Security.TlsCipherSuite})` constructor as a collection of cipher suites allowed in this policy for negotiation.</summary>
  /// <returns>The collection of cipher suites allowed in this policy for negotiation.</returns>
  public IEnumerable<TlsCipherSuite> AllowedCipherSuites { get; }

  /// <summary>Initializes a new instance of the `System.Net.Security.CipherSuitesPolicy` class that can be used for client or server authentication.</summary>
  /// <param name="allowedCipherSuites">The collection of cipher suites allowed in this policy for negotiation.</param>
  /// <exception cref="T:System.PlatformNotSupportedException">Platform is not a Linux system with OpenSSL 1.1.1 or higher or a macOS.</exception>
  public CipherSuitesPolicy(IEnumerable<TlsCipherSuite> allowedCipherSuites);
}
