import java.lang.classfile.attribute.InnerClassInfo;

/**
 * Models a single entry in the `InnerClassesAttribute`.
 */
public interface InnerClassInfo {

  /**
   * Returns the nested class described by this entry.
   */
  public ClassEntry innerClass();

  /**
   * {@return the class or interface of which this class is a member, if it is a member of a class or interface}
   */
  public Optional<ClassEntry> outerClass();

  /**
   * Returns the simple name of this class, or empty if this class is anonymous.
   */
  public Optional<Utf8Entry> innerName();

  /**
   * {@return a bit mask of flags denoting access permissions and properties of the inner class}
   */
  public int flagsMask();

  /**
   * {@return a set of flag enums denoting access permissions and properties of the nested class}
   * @throws IllegalArgumentException if the flags mask has any undefined bit set
   */
  public Set<AccessFlag> flags();

  /**
   * Returns whether a specific access flag is set.
   * @param flag the access flag
   */
  public boolean has(AccessFlag flag);

  /**
   * Returns a nested class description.
   * @param innerClass the nested class being described
   * @param outerClass the class that has the nested class as a member, if it exists
   * @param innerName the simple name of the nested class, if it is not anonymous
   * @param flags the inner class access flags
   * @throws IllegalArgumentException if `flags` is not `u2`
   */
  public static InnerClassInfo of(ClassEntry innerClass, Optional<ClassEntry> outerClass, Optional<Utf8Entry> innerName, int flags);

  /**
   * Returns a nested class description.
   * @param innerClass the nested class being described
   * @param outerClass the class that has the nested class as a member, if it exists
   * @param innerName the simple name of the nested class, if it is not anonymous
   * @param flags the inner class access flags
   * @throws IllegalArgumentException if `innerClass` or `outerClass` represents a primitive type, or if `flags` is not `u2`
   */
  public static InnerClassInfo of(ClassDesc innerClass, Optional<ClassDesc> outerClass, Optional<String> innerName, int flags);

  /**
   * Returns a nested class description.
   * @param innerClass the nested class being described
   * @param outerClass the class that has the nested class as a member, if it exists
   * @param innerName the name of the nested class, if it is not anonymous
   * @param flags the inner class access flags
   * @throws IllegalArgumentException if `innerClass` or `outerClass` represents a primitive type, or if any flag cannot be applied to the `AccessFlag.Location#INNER_CLASS` location
   */
  public static InnerClassInfo of(ClassDesc innerClass, Optional<ClassDesc> outerClass, Optional<String> innerName, AccessFlag... flags);
}
