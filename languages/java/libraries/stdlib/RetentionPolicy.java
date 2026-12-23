import java.lang.annotation.RetentionPolicy;

/**
 * Annotation retention policy.
 */
public class RetentionPolicy {

  /**
   * Return the RetentionPolicy constants in declaration order. Iterate over the array with a for-each loop.
   */
  public static RetentionPolicy[] values();

  /**
   * Look up a RetentionPolicy constant by its exact, case-sensitive name.
   * @param name The declared name without surrounding whitespace.
   * @throws IllegalArgumentException No constant has that name.
   */
  public static RetentionPolicy valueOf(String name);

  /**
   * Annotations are to be discarded by the compiler.
   */
  public static final RetentionPolicy SOURCE;

  /**
   * Annotations are to be recorded in the class file by the compiler but need not be retained by the VM at run time.
   */
  public static final RetentionPolicy CLASS;

  /**
   * Annotations are to be recorded in the class file by the compiler and retained by the VM at run time, so they may be read reflectively.
   */
  public static final RetentionPolicy RUNTIME;
}
