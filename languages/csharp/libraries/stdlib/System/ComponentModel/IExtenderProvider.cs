using System.ComponentModel;

/// <summary>Defines the interface for extending properties to other components in a container.</summary>
public interface IExtenderProvider {

  /// <summary>Specifies whether this object can provide its extender properties to the specified object.</summary>
  /// <param name="extendee">The `System.Object` to receive the extender properties.</param>
  /// <returns>`true` if this object can provide extender properties to the specified object; otherwise, `false`.</returns>
  public bool CanExtend(object extendee);
}
