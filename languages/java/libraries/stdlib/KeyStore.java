import java.security.KeyStore;

/**
 * This class represents a storage facility for cryptographic keys and certificates.
 */
public class KeyStore {

  /**
   * Returns a `KeyStore` object of the specified type.
   * @param type the type of keystore. See the KeyStore section in the Java Security Standard Algorithm Names Specification for information about standard keystore types.
   * @return a keystore object of the specified type
   * @throws KeyStoreException if no provider supports a `KeyStoreSpi` implementation for the specified type
   * @throws NullPointerException if `type` is `null`
   */
  public static KeyStore getInstance(String type);

  /**
   * Returns a `KeyStore` object of the specified type.
   * @param type the type of keystore. See the KeyStore section in the Java Security Standard Algorithm Names Specification for information about standard keystore types.
   * @param provider the name of the provider.
   * @return a keystore object of the specified type
   * @throws IllegalArgumentException if the provider name is `null` or empty
   * @throws KeyStoreException if a `KeyStoreSpi` implementation for the specified type is not available from the specified provider
   * @throws NoSuchProviderException if the specified provider is not registered in the security provider list
   * @throws NullPointerException if `type` is `null`
   */
  public static KeyStore getInstance(String type, String provider);

  /**
   * Returns a `KeyStore` object of the specified type.
   * @param type the type of keystore. See the KeyStore section in the Java Security Standard Algorithm Names Specification for information about standard keystore types.
   * @param provider the provider.
   * @return a keystore object of the specified type
   * @throws IllegalArgumentException if the specified provider is `null`
   * @throws KeyStoreException if `KeyStoreSpi` implementation for the specified type is not available from the specified `Provider` object
   * @throws NullPointerException if `type` is `null`
   */
  public static KeyStore getInstance(String type, Provider provider);

  /**
   * Returns the default keystore type as specified by the `keystore.type` security property, or the string `"pkcs12"` if no such property exists.
   * @return the default keystore type as specified by the `keystore.type` security property, or the string `"pkcs12"` if no such property exists.
   */
  public static String getDefaultType();

  /**
   * Returns the provider of this keystore.
   * @return the provider of this keystore.
   */
  public Provider getProvider();

  /**
   * Returns the type of this keystore.
   * @return the type of this keystore.
   */
  public String getType();

  /**
   * Retrieves the attributes associated with the given alias.
   * @param alias the alias name
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   * @throws NullPointerException if `alias` is `null`
   */
  public Set<Entry.Attribute> getAttributes(String alias);

  /**
   * Returns the key associated with the given alias, using the given password to recover it.
   * @param alias the alias name
   * @param password the password for recovering the key
   * @return the requested key, or `null` if the given alias does not exist or does not identify a key-related entry.
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   * @throws NoSuchAlgorithmException if the algorithm for recovering the key cannot be found
   * @throws UnrecoverableKeyException if the key cannot be recovered (e.g., the given password is wrong).
   */
  public Key getKey(String alias, char[] password);

  /**
   * Returns the certificate chain associated with the given alias.
   * @param alias the alias name
   * @return the certificate chain (ordered with the user's certificate first followed by zero or more certificate authorities), or `null` if the given alias does not exist or does not contain a certificate chain
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public Certificate[] getCertificateChain(String alias);

  /**
   * Returns the certificate associated with the given alias.
   * @param alias the alias name
   * @return the certificate, or `null` if the given alias does not exist or does not contain a certificate.
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public Certificate getCertificate(String alias);

  /**
   * Returns the creation date of the entry identified by the given alias.
   * @param alias the alias name
   * @return the creation date of this entry, or `null` if the given alias does not exist
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public Date getCreationDate(String alias);

  /**
   * Returns the instant that the entry identified by the given alias was created.
   * @param alias the alias name
   * @return the instant that the entry identified by the given alias was created, or `null` if the given alias does not exist
   * @throws KeyStoreException if the keystore has not been initialized (loaded)
   */
  public Instant getCreationInstant(String alias);

  /**
   * Assigns the given key to the given alias, protecting it with the given password.
   * @param alias the alias name
   * @param key the key to be associated with the alias
   * @param password the password to protect the key
   * @param chain the certificate chain for the corresponding public key (only required if the given key is of type `java.security.PrivateKey`).
   * @throws KeyStoreException if the keystore has not been initialized (loaded), the given key cannot be protected, or this operation fails for some other reason
   */
  public void setKeyEntry(String alias, Key key, char[] password, Certificate[] chain);

  /**
   * Assigns the given key (that has already been protected) to the given alias.
   * @param alias the alias name
   * @param key the key (in protected format) to be associated with the alias
   * @param chain the certificate chain for the corresponding public key (only useful if the protected key is of type `java.security.PrivateKey`).
   * @throws KeyStoreException if the keystore has not been initialized (loaded), or if this operation fails for some other reason.
   */
  public void setKeyEntry(String alias, byte[] key, Certificate[] chain);

  /**
   * Assigns the given trusted certificate to the given alias.
   * @param alias the alias name
   * @param cert the certificate
   * @throws KeyStoreException if the keystore has not been initialized, or the given alias already exists and does not identify an entry containing a trusted certificate, or this operation fails for some other reason.
   */
  public void setCertificateEntry(String alias, Certificate cert);

  /**
   * Deletes the entry identified by the given alias from this keystore.
   * @param alias the alias name
   * @throws KeyStoreException if the keystore has not been initialized, or if the entry cannot be removed.
   */
  public void deleteEntry(String alias);

  /**
   * Lists all the alias names of this keystore.
   * @return enumeration of the alias names
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public Enumeration<String> aliases();

  /**
   * Checks if the given alias exists in this keystore.
   * @param alias the alias name
   * @return `true` if the alias exists, `false` otherwise
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public boolean containsAlias(String alias);

  /**
   * Retrieves the number of entries in this keystore.
   * @return the number of entries in this keystore
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public int size();

  /**
   * Returns `true` if the entry identified by the given alias was created by a call to `setKeyEntry`, or created by a call to `setEntry` with a `PrivateKeyEntry` or a `SecretKeyEntry`.
   * @param alias the alias for the keystore entry to be checked
   * @return `true` if the entry identified by the given alias is a key-related entry, `false` otherwise.
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public boolean isKeyEntry(String alias);

  /**
   * Returns `true` if the entry identified by the given alias was created by a call to `setCertificateEntry`, or created by a call to `setEntry` with a `TrustedCertificateEntry`.
   * @param alias the alias for the keystore entry to be checked
   * @return `true` if the entry identified by the given alias contains a trusted certificate, `false` otherwise.
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public boolean isCertificateEntry(String alias);

  /**
   * Returns the (alias) name of the first keystore entry whose certificate matches the given certificate.
   * @param cert the certificate to match with.
   * @return the alias name of the first entry with a matching certificate, or `null` if no such entry exists in this keystore.
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public String getCertificateAlias(Certificate cert);

  /**
   * Stores this keystore to the given output stream, and protects its integrity with the given password.
   * @param stream the output stream to which this keystore is written.
   * @param password the password to generate the keystore integrity check. May be `null` if the keystore does not support or require an integrity check.
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   * @throws IOException if there was an I/O problem with data
   * @throws NoSuchAlgorithmException if the appropriate data integrity algorithm could not be found
   * @throws CertificateException if any of the certificates included in the keystore data could not be stored
   */
  public void store(OutputStream stream, char[] password);

  /**
   * Stores this keystore using the given `LoadStoreParameter`.
   * @param param the `LoadStoreParameter` that specifies how to store the keystore, which may be `null`
   * @throws IllegalArgumentException if the given `LoadStoreParameter` input is not recognized
   * @throws KeyStoreException if the keystore has not been initialized (loaded)
   * @throws IOException if there was an I/O problem with data
   * @throws NoSuchAlgorithmException if the appropriate data integrity algorithm could not be found
   * @throws CertificateException if any of the certificates included in the keystore data could not be stored
   * @throws UnsupportedOperationException if this operation is not supported
   */
  public void store(LoadStoreParameter param);

  /**
   * Loads this keystore from the given input stream.
   * @param stream the input stream from which the keystore is loaded, or `null`
   * @param password the password used to check the integrity of the keystore, the password used to unlock the keystore, or `null`
   * @throws NoSuchAlgorithmException if the algorithm used to check the integrity of the keystore cannot be found
   * @throws CertificateException if any of the certificates in the keystore could not be loaded
   */
  public void load(InputStream stream, char[] password);

  /**
   * Loads this keystore using the given `LoadStoreParameter`.
   * @param param the `LoadStoreParameter` that specifies how to load the keystore, which may be `null`
   * @throws IllegalArgumentException if the given `LoadStoreParameter` input is not recognized
   * @throws IOException if there is an I/O or format problem with the keystore data. If the error is due to an incorrect `ProtectionParameter` (e.g. wrong password) the `cause` of the `IOException` should be an `UnrecoverableKeyException`
   * @throws NoSuchAlgorithmException if the algorithm used to check the integrity of the keystore cannot be found
   * @throws CertificateException if any of the certificates in the keystore could not be loaded
   */
  public void load(LoadStoreParameter param);

  /**
   * Gets a keystore `Entry` for the specified alias with the specified protection parameter.
   * @param alias get the keystore `Entry` for this alias
   * @param protParam the `ProtectionParameter` used to protect the `Entry`, which may be `null`
   * @return the keystore `Entry` for the specified alias, or `null` if there is no such entry
   * @throws NullPointerException if `alias` is `null`
   * @throws NoSuchAlgorithmException if the algorithm for recovering the entry cannot be found
   * @throws UnrecoverableEntryException if the specified `protParam` were insufficient or invalid
   * @throws UnrecoverableKeyException if the entry is a `PrivateKeyEntry` or `SecretKeyEntry` and the specified `protParam` does not contain the information needed to recover the key (e.g. wrong password)
   * @throws KeyStoreException if the keystore has not been initialized (loaded).
   */
  public Entry getEntry(String alias, ProtectionParameter protParam);

  /**
   * Saves a keystore `Entry` under the specified alias.
   * @param alias save the keystore `Entry` under this alias
   * @param entry the `Entry` to save
   * @param protParam the `ProtectionParameter` used to protect the `Entry`, which may be `null`
   * @throws NullPointerException if `alias` or `entry` is `null`
   * @throws KeyStoreException if the keystore has not been initialized (loaded), or if this operation fails for some other reason
   */
  public void setEntry(String alias, Entry entry, ProtectionParameter protParam);

  /**
   * Determines if the keystore `Entry` for the specified `alias` is an instance or subclass of the specified `entryClass`.
   * @param alias the alias name
   * @param entryClass the entry class
   * @return `true` if the keystore `Entry` for the specified `alias` is an instance or subclass of the specified `entryClass`, `false` otherwise
   * @throws NullPointerException if `alias` or `entryClass` is `null`
   * @throws KeyStoreException if the keystore has not been initialized (loaded)
   */
  public boolean entryInstanceOf(String alias, Class<? extends KeyStore.Entry> entryClass);

  /**
   * Returns a loaded keystore object of the appropriate keystore type.
   * @param file the keystore file
   * @param password the keystore password, which may be `null`
   * @return a keystore object loaded with keystore data
   * @throws KeyStoreException if no provider supports a `KeyStoreSpi` implementation for the specified keystore file.
   * @throws NoSuchAlgorithmException if the algorithm used to check the integrity of the keystore cannot be found.
   * @throws CertificateException if any of the certificates in the keystore could not be loaded.
   * @throws IllegalArgumentException if file does not exist or does not refer to a normal file.
   * @throws NullPointerException if file is `null`.
   */
  public static KeyStore getInstance(File file, char[] password);

  /**
   * Returns a loaded keystore object of the appropriate keystore type.
   * @param file the keystore file
   * @param param the `LoadStoreParameter` that specifies how to load the keystore, which may be `null`
   * @return a keystore object loaded with keystore data
   * @throws KeyStoreException if no provider supports a `KeyStoreSpi` implementation for the specified keystore file.
   * @throws IOException if there is an I/O or format problem with the keystore data. If the error is due to an incorrect `ProtectionParameter` (e.g. wrong password) the `cause` of the `IOException` should be an `UnrecoverableKeyException`.
   * @throws NoSuchAlgorithmException if the algorithm used to check the integrity of the keystore cannot be found.
   * @throws CertificateException if any of the certificates in the keystore could not be loaded.
   * @throws IllegalArgumentException if file does not exist or does not refer to a normal file, or if param is not recognized.
   * @throws NullPointerException if file is `null`.
   */
  public static KeyStore getInstance(File file, LoadStoreParameter param);
}
