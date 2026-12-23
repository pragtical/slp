using System.Numerics;

/// <summary>Defines a mechanism for getting the additive identity of a given type.</summary>
public interface IAdditiveIdentity<TSelf,TResult> {

  /// <summary>Gets the additive identity of the current type.</summary>
  public static TResult AdditiveIdentity { get; }
}
