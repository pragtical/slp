using Microsoft.VisualBasic;

/// <summary>The `VbMath` module contains procedures used to perform mathematical operations.</summary>
public class VBMath {

  /// <summary>Initializes the random-number generator.</summary>
  public static void Randomize();

  /// <summary>Initializes the random-number generator.</summary>
  /// <param name="Number">Optional. An `Object` or any valid numeric expression.</param>
  public static void Randomize(double Number);

  /// <summary>Returns a random number of type `System.Single`.</summary>
  /// <returns>The next random number in the sequence.</returns>
  public static float Rnd();

  /// <summary>Returns a random number of type `System.Single`.</summary>
  /// <param name="Number">Optional. A `System.Single` value or any valid `System.Single` expression.</param>
  /// <returns>If number is less than zero, Rnd generates the same number every time, using `Number` as the seed. If number is greater than zero, Rnd generates the next random number in the sequence. If number is equal to zero, Rnd generates the most recently generated number. If number is not supplied, Rnd generates the next random number in the sequence.</returns>
  public static float Rnd(float Number);
}
