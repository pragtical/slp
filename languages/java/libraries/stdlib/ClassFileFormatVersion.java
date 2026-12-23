import java.lang.reflect.ClassFileFormatVersion;

/**
 * Class file format versions of the Java virtual machine.
 */
public class ClassFileFormatVersion {

  /**
   * Return the ClassFileFormatVersion constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static ClassFileFormatVersion[] values();

  /**
   * Look up a ClassFileFormatVersion constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static ClassFileFormatVersion valueOf(String name);

  /**
   * The original version.
   */
  public static final ClassFileFormatVersion RELEASE_0;

  /**
   * The version recognized by the Java Platform 1.1.
   */
  public static final ClassFileFormatVersion RELEASE_1;

  /**
   * The version introduced by the Java 2 Platform, Standard Edition, v 1.2.
   */
  public static final ClassFileFormatVersion RELEASE_2;

  /**
   * The version introduced by the Java 2 Platform, Standard Edition, v 1.3.
   */
  public static final ClassFileFormatVersion RELEASE_3;

  /**
   * The version introduced by the Java 2 Platform, Standard Edition, v 1.4.
   */
  public static final ClassFileFormatVersion RELEASE_4;

  /**
   * The version introduced by the Java 2 Platform, Standard Edition 5.0.
   */
  public static final ClassFileFormatVersion RELEASE_5;

  /**
   * The version introduced by the Java Platform, Standard Edition 6.
   */
  public static final ClassFileFormatVersion RELEASE_6;

  /**
   * The version introduced by the Java Platform, Standard Edition 7.
   */
  public static final ClassFileFormatVersion RELEASE_7;

  /**
   * The version introduced by the Java Platform, Standard Edition 8.
   */
  public static final ClassFileFormatVersion RELEASE_8;

  /**
   * The version introduced by the Java Platform, Standard Edition 9.
   */
  public static final ClassFileFormatVersion RELEASE_9;

  /**
   * The version introduced by the Java Platform, Standard Edition 10.
   */
  public static final ClassFileFormatVersion RELEASE_10;

  /**
   * The version introduced by the Java Platform, Standard Edition 11.
   */
  public static final ClassFileFormatVersion RELEASE_11;

  /**
   * The version introduced by the Java Platform, Standard Edition 12.
   */
  public static final ClassFileFormatVersion RELEASE_12;

  /**
   * The version introduced by the Java Platform, Standard Edition 13.
   */
  public static final ClassFileFormatVersion RELEASE_13;

  /**
   * The version introduced by the Java Platform, Standard Edition 14.
   */
  public static final ClassFileFormatVersion RELEASE_14;

  /**
   * The version introduced by the Java Platform, Standard Edition 15.
   */
  public static final ClassFileFormatVersion RELEASE_15;

  /**
   * The version introduced by the Java Platform, Standard Edition 16.
   */
  public static final ClassFileFormatVersion RELEASE_16;

  /**
   * The version introduced by the Java Platform, Standard Edition 17.
   */
  public static final ClassFileFormatVersion RELEASE_17;

  /**
   * The version introduced by the Java Platform, Standard Edition 18.
   */
  public static final ClassFileFormatVersion RELEASE_18;

  /**
   * The version introduced by the Java Platform, Standard Edition 19.
   */
  public static final ClassFileFormatVersion RELEASE_19;

  /**
   * The version introduced by the Java Platform, Standard Edition 20.
   */
  public static final ClassFileFormatVersion RELEASE_20;

  /**
   * The version introduced by the Java Platform, Standard Edition 21.
   */
  public static final ClassFileFormatVersion RELEASE_21;

  /**
   * The version introduced by the Java Platform, Standard Edition 22.
   */
  public static final ClassFileFormatVersion RELEASE_22;

  /**
   * The version introduced by the Java Platform, Standard Edition 23.
   */
  public static final ClassFileFormatVersion RELEASE_23;

  /**
   * The version introduced by the Java Platform, Standard Edition 24.
   */
  public static final ClassFileFormatVersion RELEASE_24;

  /**
   * The version introduced by the Java Platform, Standard Edition 25.
   */
  public static final ClassFileFormatVersion RELEASE_25;

  /**
   * The version introduced by the Java Platform, Standard Edition 26.
   */
  public static final ClassFileFormatVersion RELEASE_26;

  /**
   * The version introduced by the Java Platform, Standard Edition 27.
   */
  public static final ClassFileFormatVersion RELEASE_27;

  /**
   * Returns the latest class file format version.
   */
  public static ClassFileFormatVersion latest();

  /**
   * Returns the major class file version as an integer.
   */
  public int major();

  /**
   * {@return the latest class file format version that is usable under the runtime version argument}
   * @param rv runtime version to map to a class file format version
   * @throws NullPointerException if `rv` is `null`
   * @throws IllegalArgumentException if the feature of version argument is greater than the feature of the platform version.
   */
  public static ClassFileFormatVersion valueOf(Runtime.Version rv);

  /**
   * {@return the least runtime version that supports this class file format version; otherwise `null`}
   */
  public Runtime.Version runtimeVersion();

  /**
   * {@return the latest class file format version whose major class file version matches the argument}
   * @param major the major class file version as an integer
   * @throws IllegalArgumentException if the argument is outside of the range of major class file versions
   */
  public static ClassFileFormatVersion fromMajor(int major);
}
