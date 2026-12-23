import java.security.DrbgParameters;

/**
 * This class specifies the parameters used by a DRBG (Deterministic Random Bit Generator).
 */
public class DrbgParameters {

  /**
   * Generates a `DrbgParameters.Instantiation` object.
   * @param strength security strength in bits, -1 for default strength if used in `getInstance`.
   * @param capability capability
   * @param personalizationString personalization string as a byte array, can be `null`. The content of this byte array will be copied.
   * @return a new `Instantiation` object
   * @throws NullPointerException if `capability` is `null`
   * @throws IllegalArgumentException if `strength` is less than -1
   */
  public static Instantiation instantiation(int strength, Capability capability, byte[] personalizationString);

  /**
   * Generates a `NextBytes` object.
   * @param strength requested security strength in bits. If set to -1, the effective strength will be used.
   * @param predictionResistance prediction resistance requested
   * @param additionalInput additional input, can be `null`. The content of this byte array will be copied.
   * @throws IllegalArgumentException if `strength` is less than -1
   * @return a new `NextBytes` object
   */
  public static NextBytes nextBytes(int strength, boolean predictionResistance, byte[] additionalInput);

  /**
   * Generates a `Reseed` object.
   * @param predictionResistance prediction resistance requested
   * @param additionalInput additional input, can be `null`. The content of this byte array will be copied.
   * @return a new `Reseed` object
   */
  public static Reseed reseed(boolean predictionResistance, byte[] additionalInput);
}
