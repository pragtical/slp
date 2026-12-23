import java.security.KeyStoreSpi;

/**
 * This class defines the Service Provider Interface (SPI) for the `KeyStore` class.
 */
public class KeyStoreSpi {

  /**
   * Returns the key associated with the given alias, using the given password to recover it.
   * @param alias the alias name
   * @param password the password for recovering the key
   * @return the requested key, or `null` if the given alias does not exist or does not identify a key-related entry.
   * @throws NoSuchAlgorithmException if the algorithm for recovering the key cannot be found
   * @throws UnrecoverableKeyException if the key cannot be recovered (e.g., the given password is wrong).
   */
  public Key engineGetKey(String alias, char[] password);

  /**
   * Returns the certificate chain associated with the given alias.
   * @param alias the alias name
   * @return the certificate chain (ordered with the user's certificate first and the root certificate authority last), or `null` if the given alias * does not exist or does not contain a certificate chain
   */
  public Certificate[] engineGetCertificateChain(String alias);

  /**
   * Returns the certificate associated with the given alias.
   * @param alias the alias name
   * @return the certificate, or `null` if the given alias does not exist or does not contain a certificate.
   */
  public Certificate engineGetCertificate(String alias);

  /**
   * Returns the creation date of the entry identified by the given alias.
   * @param alias the alias name
   * @return the creation date of this entry, or `null` if the given alias does not exist
   */
  public Date engineGetCreationDate(String alias);

  /**
   * Returns the instant that the entry identified by the given alias was created.
   * @param alias the alias name
   * @return the instant that the entry identified by the given alias was created, or `null` if the given alias does not exist
   */
  public Instant engineGetCreationInstant(String alias);

  /**
   * Assigns the given key to the given alias, protecting it with the given password.
   * @param alias the alias name
   * @param key the key to be associated with the alias
   * @param password the password to protect the key
   * @param chain the certificate chain for the corresponding public key (only required if the given key is of type `java.security.PrivateKey`).
   * @throws KeyStoreException if the given key cannot be protected, or this operation fails for some other reason
   */
  public void engineSetKeyEntry(String alias, Key key, char[] password, Certificate[] chain);

  /**
   * Assigns the given key (that has already been protected) to the given alias.
   * @param alias the alias name
   * @param key the key (in protected format) to be associated with the alias
   * @param chain the certificate chain for the corresponding public key (only useful if the protected key is of type `java.security.PrivateKey`).
   * @throws KeyStoreException if this operation fails.
   */
  public void engineSetKeyEntry(String alias, byte[] key, Certificate[] chain);

  /**
   * Assigns the given certificate to the given alias.
   * @param alias the alias name
   * @param cert the certificate
   * @throws KeyStoreException if the given alias already exists and does not identify an entry containing a trusted certificate, or this operation fails for some other reason.
   */
  public void engineSetCertificateEntry(String alias, Certificate cert);

  /**
   * Deletes the entry identified by the given alias from this keystore.
   * @param alias the alias name
   * @throws KeyStoreException if the entry cannot be removed.
   */
  public void engineDeleteEntry(String alias);

  /**
   * Lists all the alias names of this keystore.
   * @return enumeration of the alias names
   */
  public Enumeration<String> engineAliases();

  /**
   * Checks if the given alias exists in this keystore.
   * @param alias the alias name
   * @return `true` if the alias exists, `false` otherwise
   */
  public boolean engineContainsAlias(String alias);

  /**
   * Retrieves the number of entries in this keystore.
   * @return the number of entries in this keystore
   */
  public int engineSize();

  /**
   * Returns `true` if the entry identified by the given alias was created by a call to `setKeyEntry`, or created by a call to `setEntry` with a `PrivateKeyEntry` or a `SecretKeyEntry`.
   * @param alias the alias for the keystore entry to be checked
   * @return `true` if the entry identified by the given alias is a key-related, `false` otherwise.
   */
  public boolean engineIsKeyEntry(String alias);

  /**
   * Returns `true` if the entry identified by the given alias was created by a call to `setCertificateEntry`, or created by a call to `setEntry` with a `TrustedCertificateEntry`.
   * @param alias the alias for the keystore entry to be checked
   * @return `true` if the entry identified by the given alias contains a trusted certificate, `false` otherwise.
   */
  public boolean engineIsCertificateEntry(String alias);

  /**
   * Returns the (alias) name of the first keystore entry whose certificate matches the given certificate.
   * @param cert the certificate to match with.
   * @return the alias name of the first entry with matching certificate, or `null` if no such entry exists in this keystore.
   */
  public String engineGetCertificateAlias(Certificate cert);

  /**
   * Stores this keystore to the given output stream, and protects its integrity with the given password.
   * @param stream the output stream to which this keystore is written.
   * @param password the password to generate the keystore integrity check. May be `null` if the keystore does not support or require an integrity check.
   * @throws IOException if there was an I/O problem with data
   * @throws NoSuchAlgorithmException if the appropriate data integrity algorithm could not be found
   * @throws CertificateException if any of the certificates included in the keystore data could not be stored
   */
  public void engineStore(OutputStream stream, char[] password);

  /**
   * Stores this keystore using the given `KeyStore.LoadStoreParameter`.
   * @param param the `KeyStore.LoadStoreParameter` that specifies how to store the keystore, which may be `null`
   * @throws IllegalArgumentException if the given `KeyStore.LoadStoreParameter` input is not recognized
   * @throws IOException if there was an I/O problem with data
   * @throws NoSuchAlgorithmException if the appropriate data integrity algorithm could not be found
   * @throws CertificateException if any of the certificates included in the keystore data could not be stored
   * @throws UnsupportedOperationException if the implementation does not support this operation
   */
  public void engineStore(KeyStore.LoadStoreParameter param);

  /**
   * Loads the keystore from the given input stream.
   * @param stream the input stream from which the keystore is loaded, or `null`
   * @param password the password used to check the integrity of the keystore, the password used to unlock the keystore, or `null`
   * @throws NoSuchAlgorithmException if the algorithm used to check the integrity of the keystore cannot be found
   * @throws CertificateException if any of the certificates in the keystore could not be loaded
   */
  public void engineLoad(InputStream stream, char[] password);

  /**
   * Loads the keystore using the given `KeyStore.LoadStoreParameter`.
   * @param param the `KeyStore.LoadStoreParameter` that specifies how to load the keystore, which may be `null`
   * @throws IllegalArgumentException if the given `KeyStore.LoadStoreParameter` input is not recognized
   * @throws IOException if there is an I/O or format problem with the keystore data. If the error is due to an incorrect `ProtectionParameter` (e.g. wrong password) the `cause` of the `IOException` should be an `UnrecoverableKeyException`
   * @throws NoSuchAlgorithmException if the algorithm used to check the integrity of the keystore cannot be found
   * @throws CertificateException if any of the certificates in the keystore could not be loaded
   */
  public void engineLoad(KeyStore.LoadStoreParameter param);

  /**
   * Retrieves the attributes associated with the given alias.
   * @param alias the alias name
   */
  public Set<Entry.Attribute> engineGetAttributes(String alias);

  /**
   * Gets a `KeyStore.Entry` for the specified alias with the specified protection parameter.
   * @param alias get the `KeyStore.Entry` for this alias
   * @param protParam the `ProtectionParameter` used to protect the `Entry`, which may be `null`
   * @return the `KeyStore.Entry` for the specified alias, or `null` if there is no such entry
   * @throws KeyStoreException if the operation failed
   * @throws NoSuchAlgorithmException if the algorithm for recovering the entry cannot be found
   * @throws UnrecoverableEntryException if the specified `protParam` were insufficient or invalid
   * @throws UnrecoverableKeyException if the entry is a `PrivateKeyEntry` or `SecretKeyEntry` and the specified `protParam` does not contain the information needed to recover the key (e.g. wrong password)
   */
  public KeyStore.Entry engineGetEntry(String alias, KeyStore.ProtectionParameter protParam);

  /**
   * Saves a `KeyStore.Entry` under the specified alias.
   * @param alias save the `KeyStore.Entry` under this alias
   * @param entry the `Entry` to save
   * @param protParam the `ProtectionParameter` used to protect the `Entry`, which may be `null`
   * @throws KeyStoreException if this operation fails
   */
  public void engineSetEntry(String alias, KeyStore.Entry entry, KeyStore.ProtectionParameter protParam);

  /**
   * Determines if the keystore `Entry` for the specified `alias` is an instance or subclass of the specified `entryClass`.
   * @param alias the alias name
   * @param entryClass the entry class
   * @return `true` if the keystore `Entry` for the specified `alias` is an instance or subclass of the specified `entryClass`, false otherwise
   */
  public boolean engineEntryInstanceOf(String alias, Class<? extends KeyStore.Entry> entryClass);

  /**
   * Probes the specified input stream to determine whether it contains a keystore that is supported by this implementation, or not.
   * @param stream the keystore data to be probed
   * @return `true` if the keystore data is supported, otherwise `false`
   * @throws IOException if there is an I/O problem with the keystore data.
   * @throws NullPointerException if stream is `null`.
   */
  public boolean engineProbe(InputStream stream);
}
