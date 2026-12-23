using System.Reflection;

/// <summary>Describes an assembly's unique identity in full.</summary>
public class AssemblyName {

  /// <summary>Gets or sets the location of the assembly as a URL.</summary>
  /// <returns>A string that is the URL location of the assembly.</returns>
  public string CodeBase { get; set; }

  /// <summary>Gets or sets a value that indicates what type of content the assembly contains.</summary>
  /// <returns>A value that indicates what type of content the assembly contains.</returns>
  public AssemblyContentType ContentType { get; set; }

  /// <summary>Gets or sets the culture supported by the assembly.</summary>
  /// <returns>An object that represents the culture supported by the assembly.</returns>
  public CultureInfo CultureInfo { get; set; }

  /// <summary>Gets or sets the name of the culture associated with the assembly.</summary>
  /// <returns>The culture name.</returns>
  public string CultureName { get; set; }

  /// <summary>Gets the URI, including escape characters, that represents the codebase.</summary>
  /// <returns>A URI with escape characters.</returns>
  public string EscapedCodeBase { get; }

  /// <summary>Gets or sets the attributes of the assembly.</summary>
  /// <returns>A value that represents the attributes of the assembly.</returns>
  public AssemblyNameFlags Flags { get; set; }

  /// <summary>Gets the full name of the assembly, also known as the display name.</summary>
  /// <returns>A string that is the full name of the assembly, also known as the display name.</returns>
  public string FullName { get; }

  /// <summary>Gets or sets the hash algorithm used by the assembly manifest.</summary>
  /// <returns>The hash algorithm used by the assembly manifest.</returns>
  public AssemblyHashAlgorithm HashAlgorithm { get; set; }

  /// <summary>Gets or sets the public and private cryptographic key pair that is used to create a strong name signature for the assembly.</summary>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET 6+ only: In all cases.</exception>
  /// <returns>The public and private cryptographic key pair to be used to create a strong name for the assembly.</returns>
  public StrongNameKeyPair KeyPair { get; set; }

  /// <summary>Gets or sets the simple name of the assembly. This is usually, but not necessarily, the file name of the manifest file of the assembly, minus its extension.</summary>
  /// <returns>The simple name of the assembly.</returns>
  public string Name { get; set; }

  /// <summary>Gets or sets a value that identifies the processor and bits-per-word of the platform targeted by an executable.</summary>
  /// <returns>One of the enumeration values that identifies the processor and bits-per-word of the platform targeted by an executable.</returns>
  public ProcessorArchitecture ProcessorArchitecture { get; set; }

  /// <summary>Gets or sets the major, minor, build, and revision numbers of the assembly.</summary>
  /// <returns>An object that represents the major, minor, build, and revision numbers of the assembly.</returns>
  public Version Version { get; set; }

  /// <summary>Gets or sets the information related to the assembly's compatibility with other assemblies.</summary>
  /// <returns>A value that represents information about the assembly's compatibility with other assemblies.</returns>
  public AssemblyVersionCompatibility VersionCompatibility { get; set; }

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyName` class.</summary>
  public AssemblyName();

  /// <summary>Initializes a new instance of the `System.Reflection.AssemblyName` class with the specified display name.</summary>
  /// <param name="assemblyName">The display name of the assembly, as returned by the `System.Reflection.AssemblyName.FullName` property.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyName` is a zero-length string.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The referenced assembly could not be found, or could not be loaded. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.IO.IOException`, instead.</exception>
  public AssemblyName(string assemblyName);

  /// <summary>Makes a copy of this `System.Reflection.AssemblyName` object.</summary>
  /// <returns>An object that is a copy of this `System.Reflection.AssemblyName` object.</returns>
  public object Clone();

  /// <summary>Gets the `System.Reflection.AssemblyName` for a given file.</summary>
  /// <param name="assemblyFile">The path for the assembly whose `System.Reflection.AssemblyName` is to be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyFile` is invalid, such as an assembly with an invalid culture.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have path discovery permission.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different sets of evidence.</exception>
  /// <returns>An object that represents the given assembly file.</returns>
  public static AssemblyName GetAssemblyName(string assemblyFile);

  /// <summary>Gets serialization information with all the data needed to recreate an instance of this `AssemblyName`.</summary>
  /// <param name="info">The object to be populated with serialization information.</param>
  /// <param name="context">The destination context of the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Gets the public key of the assembly.</summary>
  /// <exception cref="T:System.Security.SecurityException">A public key was provided (for example, by using the `System.Reflection.AssemblyName.SetPublicKey(System.Byte[])` method), but no public key token was provided.</exception>
  /// <returns>A byte array that contains the public key of the assembly.</returns>
  public byte[] GetPublicKey();

  /// <summary>Gets the public key token, which is the last 8 bytes of the SHA-1 hash of the public key under which the application or assembly is signed.</summary>
  /// <returns>A byte array that contains the public key token.</returns>
  public byte[] GetPublicKeyToken();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and is called back by the deserialization event when deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  public void OnDeserialization(object sender);

  /// <summary>Returns a value indicating whether two assembly names are the same. The comparison is based on the simple assembly names.</summary>
  /// <param name="reference">The reference assembly name.</param>
  /// <param name="definition">The assembly name that is compared to the reference assembly.</param>
  /// <returns>`true` if the simple assembly names are the same; otherwise, `false`.</returns>
  public static bool ReferenceMatchesDefinition(AssemblyName reference, AssemblyName definition);

  /// <summary>Sets the public key identifying the assembly.</summary>
  /// <param name="publicKey">A byte array containing the public key of the assembly.</param>
  public void SetPublicKey(byte[] publicKey);

  /// <summary>Sets the public key token, which is the last 8 bytes of the SHA-1 hash of the public key under which the application or assembly is signed.</summary>
  /// <param name="publicKeyToken">A byte array containing the public key token of the assembly.</param>
  public void SetPublicKeyToken(byte[] publicKeyToken);

  /// <summary>Returns the full name of the assembly, also known as the display name.</summary>
  /// <returns>The full name of the assembly, or the class name if the full name cannot be determined.</returns>
  public string ToString();
}
