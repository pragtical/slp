import java.lang.constant.ConstantDesc;

/**
 * A nominal descriptor for a loadable constant value, as defined in JVMS 4.4.
 */
public interface ConstantDesc {

  /**
   * Resolves this descriptor reflectively, emulating the resolution behavior of JVMS 5.4.3 and the access control behavior of JVMS 5.4.4.
   * @param lookup The `MethodHandles.Lookup` to provide name resolution and access control context
   * @return the resolved constant value
   * @throws ReflectiveOperationException if a class, method, or field could not be reflectively resolved in the course of resolution
   * @throws LinkageError if a linkage error occurs
   */
  public Object resolveConstantDesc(MethodHandles.Lookup lookup);
}
