import java.lang.constant.DirectMethodHandleDesc;

/**
 * A nominal descriptor for a direct `MethodHandle`.
 */
public interface DirectMethodHandleDesc extends MethodHandleDesc {

  /**
   * Returns the `kind` of the method handle described by this nominal descriptor.
   * @return the `Kind`
   */
  public Kind kind();

  /**
   * Returns the `refKind` of the method handle described by this nominal reference, as defined by `MethodHandleInfo`.
   * @return the reference kind
   */
  public int refKind();

  /**
   * Indicates if the method is declared by an interface
   * @return true if the method is declared by an interface
   */
  public boolean isOwnerInterface();

  /**
   * Returns a `ClassDesc` describing the class declaring the method or field described by this nominal descriptor.
   * @return the class declaring the method or field
   */
  public ClassDesc owner();

  /**
   * Returns the name of the method or field described by this nominal descriptor.
   * @return the name of the method or field
   */
  public String methodName();

  /**
   * Returns the lookup descriptor of the method handle described by this descriptor, after adjusting for the invocation mode.
   * @return the lookup descriptor string
   */
  public String lookupDescriptor();
}
