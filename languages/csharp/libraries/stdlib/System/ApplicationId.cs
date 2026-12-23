using System;

/// <summary>Contains information used to uniquely identify a manifest-based application. This class cannot be inherited.</summary>
public class ApplicationId {

  /// <summary>Gets a string representing the culture information for the application.</summary>
  /// <returns>The culture information for the application.</returns>
  public string Culture { get; }

  /// <summary>Gets the name of the application.</summary>
  /// <returns>The name of the application.</returns>
  public string Name { get; }

  /// <summary>Gets the target processor architecture for the application.</summary>
  /// <returns>The processor architecture of the application.</returns>
  public string ProcessorArchitecture { get; }

  /// <summary>Gets the public key token for the application.</summary>
  /// <returns>A byte array containing the public key token for the application.</returns>
  public byte[] PublicKeyToken { get; }

  /// <summary>Gets the version of the application.</summary>
  /// <returns>A `System.Version` that specifies the version of the application.</returns>
  public Version Version { get; }

  /// <summary>Initializes a new instance of the `System.ApplicationId` class.</summary>
  /// <param name="publicKeyToken">The array of bytes representing the raw public key data.</param>
  /// <param name="name">The name of the application.</param>
  /// <param name="version">A `System.Version` object that specifies the version of the application.</param>
  /// <param name="processorArchitecture">The processor architecture of the application.</param>
  /// <param name="culture">The culture of the application.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `version` is `null`. -or- `publicKeyToken` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`name` is an empty string.</exception>
  public ApplicationId(byte[] publicKeyToken, string name, Version version, string processorArchitecture, string culture);

  /// <summary>Creates and returns an identical copy of the current application identity.</summary>
  /// <returns>An `System.ApplicationId` object that represents an exact copy of the original.</returns>
  public ApplicationId Copy();

  /// <summary>Determines whether the specified `System.ApplicationId` object is equivalent to the current `System.ApplicationId`.</summary>
  /// <param name="o">The `System.ApplicationId` object to compare to the current `System.ApplicationId`.</param>
  /// <returns>`true` if the specified `System.ApplicationId` object is equivalent to the current `System.ApplicationId`; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Gets the hash code for the current application identity.</summary>
  /// <returns>The hash code for the current application identity.</returns>
  public int GetHashCode();

  /// <summary>Creates and returns a string representation of the application identity.</summary>
  /// <returns>A string representation of the application identity.</returns>
  public string ToString();
}
