import java.lang.reflect.Modifier;

/**
 * Provides `static` methods and constants to decode `classfile access and property flags` with corresponding `Java language modifiers`.
 */
public class Modifier {

  /**
   * Return `true` if the integer argument includes the `public` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `public` modifier; `false` otherwise.
   */
  public static boolean isPublic(int mod);

  /**
   * Return `true` if the integer argument includes the `private` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `private` modifier; `false` otherwise.
   */
  public static boolean isPrivate(int mod);

  /**
   * Return `true` if the integer argument includes the `protected` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `protected` modifier; `false` otherwise.
   */
  public static boolean isProtected(int mod);

  /**
   * Return `true` if the integer argument includes the `static` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `static` modifier; `false` otherwise.
   */
  public static boolean isStatic(int mod);

  /**
   * Return `true` if the integer argument includes the `final` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `final` modifier; `false` otherwise.
   */
  public static boolean isFinal(int mod);

  /**
   * Return `true` if the integer argument includes the `synchronized` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `synchronized` modifier; `false` otherwise.
   */
  public static boolean isSynchronized(int mod);

  /**
   * Return `true` if the integer argument includes the `volatile` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `volatile` modifier; `false` otherwise.
   */
  public static boolean isVolatile(int mod);

  /**
   * Return `true` if the integer argument includes the `transient` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `transient` modifier; `false` otherwise.
   */
  public static boolean isTransient(int mod);

  /**
   * Return `true` if the integer argument includes the `native` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `native` modifier; `false` otherwise.
   */
  public static boolean isNative(int mod);

  /**
   * Return `true` if the integer argument includes the `interface` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `interface` modifier; `false` otherwise.
   */
  public static boolean isInterface(int mod);

  /**
   * Return `true` if the integer argument includes the `abstract` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `abstract` modifier; `false` otherwise.
   */
  public static boolean isAbstract(int mod);

  /**
   * Return `true` if the integer argument includes the `strictfp` modifier, `false` otherwise.
   * @param mod a set of modifiers
   * @return `true` if `mod` includes the `strictfp` modifier; `false` otherwise.
   */
  public static boolean isStrict(int mod);

  /**
   * Return a string describing the access modifier flags in the specified modifier.
   * @param mod a set of modifiers
   * @return a string representation of the set of modifiers represented by `mod`
   */
  public static String toString(int mod);

  /**
   * The `int` value representing the `public` modifier.
   */
  public static final int PUBLIC;

  /**
   * The `int` value representing the `private` modifier.
   */
  public static final int PRIVATE;

  /**
   * The `int` value representing the `protected` modifier.
   */
  public static final int PROTECTED;

  /**
   * The `int` value representing the `static` modifier.
   */
  public static final int STATIC;

  /**
   * The `int` value representing the `final` modifier.
   */
  public static final int FINAL;

  /**
   * The `int` value representing the `synchronized` modifier.
   */
  public static final int SYNCHRONIZED;

  /**
   * The `int` value representing the `volatile` modifier.
   */
  public static final int VOLATILE;

  /**
   * The `int` value representing the `transient` modifier.
   */
  public static final int TRANSIENT;

  /**
   * The `int` value representing the `native` modifier.
   */
  public static final int NATIVE;

  /**
   * The `int` value representing the `interface` modifier.
   */
  public static final int INTERFACE;

  /**
   * The `int` value representing the `abstract` modifier.
   */
  public static final int ABSTRACT;

  /**
   * The `int` value representing the `strictfp` modifier.
   */
  public static final int STRICT;

  /**
   * Return an `int` value OR-ing together the source language modifiers that can be applied to a class.
   * @return an `int` value OR-ing together the source language modifiers that can be applied to a class.
   */
  public static int classModifiers();

  /**
   * Return an `int` value OR-ing together the source language modifiers that can be applied to an interface.
   * @return an `int` value OR-ing together the source language modifiers that can be applied to an interface.
   */
  public static int interfaceModifiers();

  /**
   * Return an `int` value OR-ing together the source language modifiers that can be applied to a constructor.
   * @return an `int` value OR-ing together the source language modifiers that can be applied to a constructor.
   */
  public static int constructorModifiers();

  /**
   * Return an `int` value OR-ing together the source language modifiers that can be applied to a method.
   * @return an `int` value OR-ing together the source language modifiers that can be applied to a method.
   */
  public static int methodModifiers();

  /**
   * Return an `int` value OR-ing together the source language modifiers that can be applied to a field.
   * @return an `int` value OR-ing together the source language modifiers that can be applied to a field.
   */
  public static int fieldModifiers();

  /**
   * Return an `int` value OR-ing together the source language modifiers that can be applied to a parameter.
   * @return an `int` value OR-ing together the source language modifiers that can be applied to a parameter.
   */
  public static int parameterModifiers();
}
