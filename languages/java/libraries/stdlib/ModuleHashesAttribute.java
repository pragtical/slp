import java.lang.classfile.attribute.ModuleHashesAttribute;

/**
 * Models the `ModuleHashes` attribute, which appears on classes that `represent` module descriptors to capture the hashes of a set of co-delivered modules.
 */
public interface ModuleHashesAttribute extends Attribute, ClassElement {

  /**
   * Returns the algorithm name used to compute the hash.
   */
  public Utf8Entry algorithm();

  /**
   * Returns the hash information about related modules.
   */
  public List<ModuleHashInfo> hashes();

  /**
   * Returns a `ModuleHashes` attribute.
   * @param algorithm the hashing algorithm
   * @param hashes the hash descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static ModuleHashesAttribute of(String algorithm, List<ModuleHashInfo> hashes);

  /**
   * Returns a `ModuleHashes` attribute.
   * @param algorithm the hashing algorithm
   * @param hashes the hash descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static ModuleHashesAttribute of(String algorithm, ModuleHashInfo... hashes);

  /**
   * Returns a `ModuleHashes` attribute.
   * @param algorithm the hashing algorithm
   * @param hashes the hash descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static ModuleHashesAttribute of(Utf8Entry algorithm, List<ModuleHashInfo> hashes);

  /**
   * Returns a `ModuleHashes` attribute.
   * @param algorithm the hashing algorithm
   * @param hashes the hash descriptions
   * @throws IllegalArgumentException if the number of descriptions exceeds the limit of `u2`
   */
  public static ModuleHashesAttribute of(Utf8Entry algorithm, ModuleHashInfo... hashes);
}
