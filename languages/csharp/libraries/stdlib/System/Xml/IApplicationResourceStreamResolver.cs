using System.Xml;

/// <summary>Represents an application resource stream resolver.</summary>
public interface IApplicationResourceStreamResolver {

  /// <summary>Returns an application resource stream from the specified URI.</summary>
  /// <param name="relativeUri">The relative URI.</param>
  /// <returns>An application resource stream.</returns>
  public Stream GetApplicationResourceStream(Uri relativeUri);
}
