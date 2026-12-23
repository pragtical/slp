import java.lang.reflect.AccessFlag;

/**
 * Represents a JVM access or module-related flag on a runtime member, such as a `class`, `field`, or `method`.
 */
public class AccessFlag {

  /**
   * Return the AccessFlag constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static AccessFlag[] values();

  /**
   * Look up a AccessFlag constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static AccessFlag valueOf(String name);

  /**
   * The access flag `ACC_PUBLIC`, corresponding to the source modifier `public`, with a mask value of `{@value "0x%04x" Modifier#PUBLIC}`.
   */
  public static final AccessFlag PUBLIC;

  /**
   * The access flag `ACC_PRIVATE`, corresponding to the source modifier `private`, with a mask value of `{@value "0x%04x" Modifier#PRIVATE}`.
   */
  public static final AccessFlag PRIVATE;

  /**
   * The access flag `ACC_PROTECTED`, corresponding to the source modifier `protected`, with a mask value of `{@value "0x%04x" Modifier#PROTECTED}`.
   */
  public static final AccessFlag PROTECTED;

  /**
   * The access flag `ACC_STATIC`, corresponding to the source modifier `static`, with a mask value of `{@value "0x%04x" Modifier#STATIC}`.
   */
  public static final AccessFlag STATIC;

  /**
   * The access flag `ACC_FINAL`, corresponding to the source modifier `final`, with a mask value of `{@value "0x%04x" Modifier#FINAL}`.
   */
  public static final AccessFlag FINAL;

  /**
   * The access flag `ACC_SUPER` with a mask value of `0x0020`.
   */
  public static final AccessFlag SUPER;

  /**
   * The module flag `ACC_OPEN` with a mask value of `0x0020`.
   */
  public static final AccessFlag OPEN;

  /**
   * The module requires flag `ACC_TRANSITIVE` with a mask value of `0x0020`.
   */
  public static final AccessFlag TRANSITIVE;

  /**
   * The access flag `ACC_SYNCHRONIZED`, corresponding to the source modifier `synchronized`, with a mask value of `{@value "0x%04x" Modifier#SYNCHRONIZED}`.
   */
  public static final AccessFlag SYNCHRONIZED;

  /**
   * The module requires flag `ACC_STATIC_PHASE` with a mask value of `0x0040`.
   */
  public static final AccessFlag STATIC_PHASE;

  /**
   * The access flag `ACC_VOLATILE`, corresponding to the source modifier `volatile`, with a mask value of `{@value "0x%04x" Modifier#VOLATILE}`.
   */
  public static final AccessFlag VOLATILE;

  /**
   * The access flag `ACC_BRIDGE` with a mask value of `{@value "0x%04x" Modifier#BRIDGE}`
   */
  public static final AccessFlag BRIDGE;

  /**
   * The access flag `ACC_TRANSIENT`, corresponding to the source modifier `transient`, with a mask value of `{@value "0x%04x" Modifier#TRANSIENT}`.
   */
  public static final AccessFlag TRANSIENT;

  /**
   * The access flag `ACC_VARARGS` with a mask value of `{@value "0x%04x" Modifier#VARARGS}`.
   */
  public static final AccessFlag VARARGS;

  /**
   * The access flag `ACC_NATIVE`, corresponding to the source modifier `native`, with a mask value of `{@value "0x%04x" Modifier#NATIVE}`.
   */
  public static final AccessFlag NATIVE;

  /**
   * The access flag `ACC_INTERFACE` with a mask value of `0x0200`.
   */
  public static final AccessFlag INTERFACE;

  /**
   * The access flag `ACC_ABSTRACT`, corresponding to the source modifier `abstract`, with a mask value of `{@value "0x%04x" Modifier#ABSTRACT}`.
   */
  public static final AccessFlag ABSTRACT;

  /**
   * The access flag `ACC_STRICT`, corresponding to the source modifier `strictfp`, with a mask value of `{@value "0x%04x" Modifier#STRICT}`.
   */
  public static final AccessFlag STRICT;

  /**
   * The access flag `ACC_SYNTHETIC` with a mask value of `{@value "0x%04x" Modifier#SYNTHETIC}`.
   */
  public static final AccessFlag SYNTHETIC;

  /**
   * The access flag `ACC_ANNOTATION` with a mask value of `{@value "0x%04x" Modifier#ANNOTATION}`.
   */
  public static final AccessFlag ANNOTATION;

  /**
   * The access flag `ACC_ENUM` with a mask value of `{@value "0x%04x" Modifier#ENUM}`.
   */
  public static final AccessFlag ENUM;

  /**
   * The access flag `ACC_MANDATED` with a mask value of `{@value "0x%04x" Modifier#MANDATED}`.
   */
  public static final AccessFlag MANDATED;

  /**
   * The access flag `ACC_MODULE` with a mask value of `0x8000`.
   */
  public static final AccessFlag MODULE;

  /**
   * Returns the corresponding mask for the access flag.
   */
  public int mask();

  /**
   * {@return whether or not this flag has a directly corresponding modifier in the Java programming language}
   */
  public boolean sourceModifier();

  /**
   * {@return locations this flag can be applied to in the current class file format version}
   */
  public Set<Location> locations();

  /**
   * {@return locations this flag can be applied to in the given class file format version}
   * @param cffv the class file format version to use
   * @throws NullPointerException if the parameter is `null`
   */
  public Set<Location> locations(ClassFileFormatVersion cffv);

  /**
   * {@return an unmodifiable set of access flags for the given mask value appropriate for the location in the current class file format version}
   * @param mask bit mask of access flags
   * @param location context to interpret mask value
   * @throws IllegalArgumentException if the mask contains bit positions not defined for the location in the current class file format
   * @throws NullPointerException if `location` is `null`
   */
  public static Set<AccessFlag> maskToAccessFlags(int mask, Location location);

  /**
   * {@return an unmodifiable set of access flags for the given mask value appropriate for the location in the given class file format version}
   * @param mask bit mask of access flags
   * @param location context to interpret mask value
   * @param cffv the class file format to interpret mask value
   * @throws IllegalArgumentException if the mask contains bit positions not defined for the location in the given class file format
   * @throws NullPointerException if `location` or `cffv` is `null`
   */
  public static Set<AccessFlag> maskToAccessFlags(int mask, Location location, ClassFileFormatVersion cffv);
}
