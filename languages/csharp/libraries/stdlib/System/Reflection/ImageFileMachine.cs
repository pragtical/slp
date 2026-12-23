using System.Reflection;

/// <summary>Identifies the platform targeted by an executable.</summary>
public enum ImageFileMachine {

  /// <summary>Targets a 32-bit Intel processor.</summary>
  I386,

  /// <summary>Targets an ARM processor.</summary>
  ARM,

  /// <summary>Targets a 64-bit Intel processor.</summary>
  IA64,

  /// <summary>Targets a 64-bit AMD processor.</summary>
  AMD64,
}
