import java.security.cert.PolicyNode;

/**
 * An immutable valid policy tree node as defined by the PKIX certification path validation algorithm.
 */
public interface PolicyNode {

  /**
   * Returns the parent of this node, or `null` if this is the root node.
   * @return the parent of this node, or `null` if this is the root node
   */
  public PolicyNode getParent();

  /**
   * Returns an iterator over the children of this node.
   * @return an iterator over the children of this node
   */
  public Iterator<? extends PolicyNode> getChildren();

  /**
   * Returns the depth of this node in the valid policy tree.
   * @return the depth of this node (0 for the root node, 1 for its children, and so on)
   */
  public int getDepth();

  /**
   * Returns the valid policy represented by this node.
   * @return the `String` OID of the valid policy represented by this node. For the root node, this method always returns the special anyPolicy OID: "2.5.29.32.0".
   */
  public String getValidPolicy();

  /**
   * Returns the set of policy qualifiers associated with the valid policy represented by this node.
   * @return an immutable `Set` of `PolicyQualifierInfo`s. For the root node, this is always an empty `Set`.
   */
  public Set<? extends PolicyQualifierInfo> getPolicyQualifiers();

  /**
   * Returns the set of expected policies that would satisfy this node's valid policy in the next certificate to be processed.
   * @return an immutable `Set` of expected policy `String` OIDs. For the root node, this method always returns a `Set` with one element, the special anyPolicy OID: "2.5.29.32.0".
   */
  public Set<String> getExpectedPolicies();

  /**
   * Returns the criticality indicator of the certificate policy extension in the most recently processed certificate.
   * @return `true` if extension marked critical, `false` otherwise. For the root node, `false` is always returned.
   */
  public boolean isCritical();
}
