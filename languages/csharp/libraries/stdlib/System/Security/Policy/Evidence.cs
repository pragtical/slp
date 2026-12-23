using System.Security.Policy;

/// <summary>Defines the set of information that constitutes input to security policy decisions. This class cannot be inherited.</summary>
public class Evidence {

  /// <summary>Gets the number of evidence objects in the evidence set.</summary>
  /// <returns>The number of evidence objects in the evidence set.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the evidence set is read-only.</summary>
  /// <returns>Always `false`, because read-only evidence sets are not supported.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether the evidence set is thread-safe.</summary>
  /// <returns>Always `false` because thread-safe evidence sets are not supported.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets a value indicating whether the evidence is locked.</summary>
  /// <returns>`true` if the evidence is locked; otherwise, `false`. The default is `false`.</returns>
  public bool Locked { get; set; }

  /// <summary>Gets the synchronization root.</summary>
  /// <returns>Always `this` (`Me` in Visual Basic), because synchronization of evidence sets is not supported.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new empty instance of the `System.Security.Policy.Evidence` class.</summary>
  public Evidence();

  /// <summary>Initializes a new instance of the `System.Security.Policy.Evidence` class from multiple sets of host and assembly evidence.</summary>
  /// <param name="hostEvidence">The host evidence from which to create the new instance.</param>
  /// <param name="assemblyEvidence">The assembly evidence from which to create the new instance.</param>
  public Evidence(object[] hostEvidence, object[] assemblyEvidence);

  /// <summary>Initializes a new instance of the `System.Security.Policy.Evidence` class from a shallow copy of an existing one.</summary>
  /// <param name="evidence">The `System.Security.Policy.Evidence` instance from which to create the new instance. This instance is not deep-copied.</param>
  /// <exception cref="T:System.ArgumentException">The `evidence` parameter is not a valid instance of `System.Security.Policy.Evidence`.</exception>
  public Evidence(Evidence evidence);

  /// <summary>Initializes a new instance of the `System.Security.Policy.Evidence` class from multiple sets of host and assembly evidence.</summary>
  /// <param name="hostEvidence">The host evidence from which to create the new instance.</param>
  /// <param name="assemblyEvidence">The assembly evidence from which to create the new instance.</param>
  public Evidence(EvidenceBase[] hostEvidence, EvidenceBase[] assemblyEvidence);

  /// <summary>Adds the specified assembly evidence to the evidence set.</summary>
  /// <param name="id">Any evidence object.</param>
  /// <exception cref="T:System.ArgumentNullException">`id` is null.</exception>
  /// <exception cref="T:System.ArgumentException">`id` is not serializable.</exception>
  public void AddAssembly(object id);

  /// <summary>Adds an evidence object of the specified type to the assembly-supplied evidence list.</summary>
  /// <param name="evidence">The assembly evidence to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`evidence` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Evidence of type `T` is already in the list.</exception>
  /// <exception cref="T:System.ArgumentException">`evidence` is not serializable.</exception>
  public void AddAssemblyEvidence<T>(T evidence);

  /// <summary>Adds the specified evidence supplied by the host to the evidence set.</summary>
  /// <param name="id">Any evidence object.</param>
  /// <exception cref="T:System.ArgumentNullException">`id` is null.</exception>
  /// <exception cref="T:System.ArgumentException">`id` is not serializable.</exception>
  public void AddHost(object id);

  /// <summary>Adds host evidence of the specified type to the host evidence collection.</summary>
  /// <param name="evidence">The host evidence to add.</param>
  /// <exception cref="T:System.ArgumentNullException">`evidence` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">Evidence of type `T` is already in the list.</exception>
  public void AddHostEvidence<T>(T evidence);

  /// <summary>Removes the host and assembly evidence from the evidence set.</summary>
  public void Clear();

  /// <summary>Returns a duplicate copy of this evidence object.</summary>
  /// <returns>A duplicate copy of this evidence object.</returns>
  public Evidence Clone();

  /// <summary>Copies evidence objects to an `System.Array`.</summary>
  /// <param name="array">The target array to which to copy evidence objects.</param>
  /// <param name="index">The zero-based position in the array to which to begin copying evidence objects.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is null.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the range of the target array.</exception>
  public void CopyTo(Array array, int index);

  /// <summary>Enumerates evidence provided by the assembly.</summary>
  /// <returns>An enumerator for evidence added by the `System.Security.Policy.Evidence.AddAssembly(System.Object)` method.</returns>
  public IEnumerator GetAssemblyEnumerator();

  /// <summary>Gets assembly evidence of the specified type from the collection.</summary>
  /// <returns>Evidence of type `T` in the assembly evidence collection.</returns>
  public T GetAssemblyEvidence<T>();

  /// <summary>Enumerates all evidence in the set, both that provided by the host and that provided by the assembly.</summary>
  /// <returns>An enumerator for evidence added by both the `System.Security.Policy.Evidence.AddHost(System.Object)` method and the `System.Security.Policy.Evidence.AddAssembly(System.Object)` method.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Enumerates evidence supplied by the host.</summary>
  /// <returns>An enumerator for evidence added by the `System.Security.Policy.Evidence.AddHost(System.Object)` method.</returns>
  public IEnumerator GetHostEnumerator();

  /// <summary>Gets host evidence of the specified type from the collection.</summary>
  /// <returns>Evidence of type `T` in the host evidence collection.</returns>
  public T GetHostEvidence<T>();

  /// <summary>Merges the specified evidence set into the current evidence set.</summary>
  /// <param name="evidence">The evidence set to be merged into the current evidence set.</param>
  /// <exception cref="T:System.ArgumentException">The `evidence` parameter is not a valid instance of `System.Security.Policy.Evidence`.</exception>
  /// <exception cref="T:System.Security.SecurityException">`System.Security.Policy.Evidence.Locked` is `true`, the code that calls this method does not have `System.Security.Permissions.SecurityPermissionFlag.ControlEvidence`, and the `evidence` parameter has a host list that is not empty.</exception>
  public void Merge(Evidence evidence);

  /// <summary>Removes the evidence for a given type from the host and assembly enumerations.</summary>
  /// <param name="t">The type of the evidence to be removed.</param>
  /// <exception cref="T:System.ArgumentNullException">`t` is null.</exception>
  public void RemoveType(Type t);
}
