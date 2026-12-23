import java.lang.reflect.Member;

/**
 * Member is an interface that reflects identifying information about a single member (a field or a method) or a constructor.
 */
public interface Member {

  /**
   * Identifies the set of all public members of a class or interface, including inherited members.
   */
  public static final int PUBLIC;

  /**
   * Identifies the set of declared members of a class or interface.
   */
  public static final int DECLARED;

  /**
   * Returns the Class object representing the class or interface that declares the member or constructor represented by this Member.
   * @return an object representing the declaring class of the underlying member
   */
  public Class<?> getDeclaringClass();

  /**
   * Returns the simple name of the underlying member or constructor represented by this Member.
   * @return the simple name of the underlying member
   */
  public String getName();

  /**
   * Returns the Java language modifiers for the member or constructor represented by this Member, as an integer.
   * @return the Java language modifiers for the underlying member
   */
  public int getModifiers();

  /**
   * Returns an unmodifiable set of the `access flags` for this member, possibly empty.
   */
  public Set<AccessFlag> accessFlags();

  /**
   * Returns `true` if this member was introduced by the compiler; returns `false` otherwise.
   * @return true if and only if this member was introduced by the compiler.
   */
  public boolean isSynthetic();
}
