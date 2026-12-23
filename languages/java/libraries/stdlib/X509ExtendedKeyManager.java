import javax.net.ssl.X509ExtendedKeyManager;

/**
 * Abstract class that provides for extension of the X509KeyManager interface.
 */
public class X509ExtendedKeyManager extends X509KeyManager {

  /**
   * Choose an alias to authenticate the client side of an `SSLEngine` connection given the public key type and the list of certificate issuer authorities recognized by the peer (if any).
   * @param keyType the key algorithm type name(s), ordered with the most-preferred key type first.
   * @param issuers the list of acceptable CA issuer subject names or null if it does not matter which issuers are used.
   * @param engine the `SSLEngine` to be used for this connection. This parameter can be null, which indicates that implementations of this interface are free to select an alias applicable to any engine.
   * @return the alias name for the desired key, or null if there are no matches.
   */
  public String chooseEngineClientAlias(String[] keyType, Principal[] issuers, SSLEngine engine);

  /**
   * Choose an alias to authenticate the server side of an `SSLEngine` connection given the public key type and the list of certificate issuer authorities recognized by the peer (if any).
   * @param keyType the key algorithm type name.
   * @param issuers the list of acceptable CA issuer subject names or null if it does not matter which issuers are used.
   * @param engine the `SSLEngine` to be used for this connection. This parameter can be null, which indicates that implementations of this interface are free to select an alias applicable to any engine.
   * @return the alias name for the desired key, or null if there are no matches.
   */
  public String chooseEngineServerAlias(String keyType, Principal[] issuers, SSLEngine engine);
}
