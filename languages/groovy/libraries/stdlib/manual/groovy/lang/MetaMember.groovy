import groovy.lang.MetaMember;

/** Use `groovy.lang.MetaMember` to access these members. */
class MetaMember {

  /** Returns the Java modifier bit set for this meta member. */
  int getModifiers();

  /** Returns the simple name of this meta member. */
  String getName();

  /** Indicates whether this member is declared final. */
  boolean isFinal();

  /** Indicates whether this member has package visibility. */
  boolean isPackagePrivate();

  /** Indicates whether this member is declared private. */
  boolean isPrivate();

  /** Indicates whether this member is declared protected. */
  boolean isProtected();

  /** Indicates whether this member is declared public. */
  boolean isPublic();

  /** Indicates whether this member is declared static. */
  boolean isStatic();

  /** Indicates whether this member is synthetic from the JVM's perspective. */
  boolean isSynthetic();

}
