import java.lang.classfile.attribute.NestMembersAttribute;

/**
 * Models the `NestMembers` attribute (JVMS 4.7.29), which indicates that this class is the host of a nest and the other nest members.
 */
public interface NestMembersAttribute extends Attribute, ClassElement {

  /**
   * Returns the classes belonging to the nest hosted by this class.
   */
  public List<ClassEntry> nestMembers();

  /**
   * Returns a `NestMembers` attribute.
   * @param nestMembers the member classes of the nest
   * @throws IllegalArgumentException if the number of member classes exceeds the limit of `u2`
   */
  public static NestMembersAttribute of(List<ClassEntry> nestMembers);

  /**
   * Returns a `NestMembers` attribute.
   * @param nestMembers the member classes of the nest
   * @throws IllegalArgumentException if the number of member classes exceeds the limit of `u2`
   */
  public static NestMembersAttribute of(ClassEntry... nestMembers);

  /**
   * Returns a `NestMembers` attribute.
   * @param nestMembers the member classes of the nest
   * @throws IllegalArgumentException if any of `nestMembers` is primitive, or if the number of member classes exceeds the limit of `u2`
   */
  public static NestMembersAttribute ofSymbols(List<ClassDesc> nestMembers);

  /**
   * Returns a `NestMembers` attribute.
   * @param nestMembers the member classes of the nest
   * @throws IllegalArgumentException if any of `nestMembers` is primitive, or if the number of member classes exceeds the limit of `u2`
   */
  public static NestMembersAttribute ofSymbols(ClassDesc... nestMembers);
}
