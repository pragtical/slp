import java.security.cert.CertStore;

/**
 * A class for retrieving `Certificate`s and `CRL`s from a repository.
 */
public class CertStore {

  /**
   * Returns a `Collection` of `Certificate`s that match the specified selector.
   * @param selector A `CertSelector` used to select which `Certificate`s should be returned. Specify `null` to return all `Certificate`s (if supported).
   * @return A `Collection` of `Certificate`s that match the specified selector (never `null`)
   * @throws CertStoreException if an exception occurs
   */
  public Collection<? extends Certificate> getCertificates(CertSelector selector);

  /**
   * Returns a `Collection` of `CRL`s that match the specified selector.
   * @param selector A `CRLSelector` used to select which `CRL`s should be returned. Specify `null` to return all `CRL`s (if supported).
   * @return A `Collection` of `CRL`s that match the specified selector (never `null`)
   * @throws CertStoreException if an exception occurs
   */
  public Collection<? extends CRL> getCRLs(CRLSelector selector);

  /**
   * Returns a `CertStore` object that implements the specified `CertStore` type and is initialized with the specified parameters.
   * @param type the name of the requested `CertStore` type. See the CertStore section in the Java Security Standard Algorithm Names Specification for information about standard types.
   * @param params the initialization parameters (may be `null`).
   * @return a `CertStore` object that implements the specified `CertStore` type
   * @throws InvalidAlgorithmParameterException if the specified initialization parameters are inappropriate for this `CertStore`
   * @throws NoSuchAlgorithmException if no `Provider` supports a `CertStoreSpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static CertStore getInstance(String type, CertStoreParameters params);

  /**
   * Returns a `CertStore` object that implements the specified `CertStore` type.
   * @param type the requested `CertStore` type. See the CertStore section in the Java Security Standard Algorithm Names Specification for information about standard types.
   * @param params the initialization parameters (may be `null`).
   * @param provider the name of the provider.
   * @return a `CertStore` object that implements the specified type
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws InvalidAlgorithmParameterException if the specified initialization parameters are inappropriate for this `CertStore`
   * @throws NoSuchAlgorithmException if a `CertStoreSpi` implementation for the specified type is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `type` is `null`
   */
  public static CertStore getInstance(String type, CertStoreParameters params, String provider);

  /**
   * Returns a `CertStore` object that implements the specified `CertStore` type.
   * @param type the requested `CertStore` type. See the CertStore section in the Java Security Standard Algorithm Names Specification for information about standard types.
   * @param params the initialization parameters (may be `null`).
   * @param provider the provider.
   * @return a `CertStore` object that implements the specified type
   * @throws IllegalArgumentException if the `provider` is null
   * @throws InvalidAlgorithmParameterException if the specified initialization parameters are inappropriate for this `CertStore`
   * @throws NoSuchAlgorithmException if a `CertStoreSpi` implementation for the specified type is not available from the specified Provider object
   * @throws NullPointerException if `type` is `null`
   */
  public static CertStore getInstance(String type, CertStoreParameters params, Provider provider);

  /**
   * Returns the parameters used to initialize this `CertStore`.
   * @return the parameters used to initialize this `CertStore` (may be `null`)
   */
  public CertStoreParameters getCertStoreParameters();

  /**
   * Returns the type of this `CertStore`.
   * @return the type of this `CertStore`
   */
  public String getType();

  /**
   * Returns the provider of this `CertStore`.
   * @return the provider of this `CertStore`
   */
  public Provider getProvider();

  /**
   * Returns the default `CertStore` type as specified by the `certstore.type` security property, or the string `"LDAP"` if no such property exists.
   * @return the default `CertStore` type as specified by the `certstore.type` security property, or the string `"LDAP"` if no such property exists.
   */
  public static String getDefaultType();
}
