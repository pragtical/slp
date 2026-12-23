import java.lang.classfile.attribute.BootstrapMethodsAttribute;

/**
 * Models the `BootstrapMethods` attribute (JVMS 4.7.23), which stores symbolic information for the execution of bootstrap methods, used by dynamically-computed call sites and constants.
 */
public interface BootstrapMethodsAttribute extends Attribute {

  /**
   * Returns the elements of the bootstrap method table.
   */
  public List<BootstrapMethodEntry> bootstrapMethods();

  /**
   * Returns the size of the bootstrap methods table.
   */
  public int bootstrapMethodsSize();
}
