using System;

/// <summary>Used to set the default loader optimization policy for the main method of an executable application.</summary>
public class LoaderOptimizationAttribute : Attribute {

  /// <summary>Gets the current `System.LoaderOptimization` value for this instance.</summary>
  /// <returns>A `System.LoaderOptimization` constant.</returns>
  public LoaderOptimization Value { get; }

  /// <summary>Initializes a new instance of the `System.LoaderOptimizationAttribute` class to the specified value.</summary>
  /// <param name="value">A value equivalent to a `System.LoaderOptimization` constant.</param>
  public LoaderOptimizationAttribute(byte value);

  /// <summary>Initializes a new instance of the `System.LoaderOptimizationAttribute` class to the specified value.</summary>
  /// <param name="value">A `System.LoaderOptimization` constant.</param>
  public LoaderOptimizationAttribute(LoaderOptimization value);
}
