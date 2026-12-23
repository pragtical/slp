using System.Threading;

/// <summary>Specifies the apartment state of a `System.Threading.Thread`.</summary>
public enum ApartmentState {

  /// <summary>The `System.Threading.Thread` will create and enter a single-threaded apartment.</summary>
  STA,

  /// <summary>The `System.Threading.Thread` will create and enter a multithreaded apartment.</summary>
  MTA,

  /// <summary>The `System.Threading.Thread.ApartmentState` property has not been set.</summary>
  Unknown,
}
