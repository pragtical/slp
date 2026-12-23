using System.Runtime.Serialization.Formatters;

/// <summary>Specifies the level of automatic deserialization for .NET Framework remoting.</summary>
public enum TypeFilterLevel {

  /// <summary>The low deserialization level for .NET Framework remoting. It supports types associated with basic remoting functionality.</summary>
  Low,

  /// <summary>The full deserialization level for .NET Framework remoting. It supports all types that remoting supports in all situations.</summary>
  Full,
}
