import java.lang.classfile.constantpool.InvokeDynamicEntry;

/**
 * Models a `CONSTANT_InvokeDynamic_info` structure, or the symbolic reference to a <dfn>"dynamically-computed call site"</dfn>, in the constant pool of a `class` file.
 */
public interface InvokeDynamicEntry extends DynamicConstantPoolEntry {

  /**
   * {@return a symbolic descriptor for the `invocation type` of this dynamic call site}
   */
  public MethodTypeDesc typeSymbol();

  /**
   * Returns a symbolic descriptor for this dynamic call site.
   */
  public DynamicCallSiteDesc asSymbol();
}
