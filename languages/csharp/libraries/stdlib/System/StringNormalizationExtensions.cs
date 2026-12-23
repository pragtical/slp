using System;

/// <summary>Provides extension methods to work with string normalization.</summary>
public class StringNormalizationExtensions {

  /// <summary>Indicates whether the specified string is in Unicode normalization form C.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` contains invalid Unicode characters.</exception>
  /// <returns>`true` if `value` is in normalization form C; otherwise, `false`.</returns>
  public static bool IsNormalized(string strInput);

  /// <summary>Indicates whether a string is in a specified Unicode normalization form.</summary>
  /// <param name="normalizationForm">A Unicode normalization form.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` contains invalid Unicode characters.</exception>
  /// <returns>`true` if `value` is in normalization form `normalizationForm`; otherwise, `false`.</returns>
  public static bool IsNormalized(string strInput, NormalizationForm normalizationForm);

  /// <summary>Determines whether the specified span of characters is in a normalized form.</summary>
  /// <param name="source">The span of characters to check.</param>
  /// <param name="normalizationForm">The normalization form to use.</param>
  /// <exception cref="T:System.ArgumentException">The specified character span contains an invalid code point or the normalization form is invalid.</exception>
  /// <returns>`true` if the specified span of characters is in a normalized form; otherwise, `false`.</returns>
  public static bool IsNormalized(ReadOnlySpan<char> source, NormalizationForm normalizationForm = 1);

  /// <summary>Normalizes a string to a Unicode normalization form C.</summary>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` contains invalid Unicode characters.</exception>
  /// <returns>A new string whose textual value is the same as `value` but whose binary representation is in Unicode normalization form C.</returns>
  public static string Normalize(string strInput);

  /// <summary>Normalizes the specified span of characters to the specified normalization form.</summary>
  /// <param name="source">The span of characters to normalize.</param>
  /// <param name="destination">The buffer to write the normalized characters to.</param>
  /// <param name="charsWritten">When this method returns, contains the number of characters written to `destination`.</param>
  /// <param name="normalizationForm">The normalization form to use.</param>
  /// <exception cref="T:System.ArgumentException">The specified character span contains an invalid code point or the normalization form is invalid.</exception>
  /// <returns>`true` if the specified span of characters was successfully normalized; otherwise, `false`.</returns>
  public static bool TryNormalize(ReadOnlySpan<char> source, Span<char> destination, out int charsWritten, NormalizationForm normalizationForm = 1);

  /// <summary>Normalizes a string to the specified Unicode normalization form.</summary>
  /// <param name="normalizationForm">The Unicode normalization form.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`value` contains invalid Unicode characters.</exception>
  /// <returns>A new string whose textual value is the same as `value` but whose binary representation is in the `normalizationForm` normalization form.</returns>
  public static string Normalize(string strInput, NormalizationForm normalizationForm);

  /// <summary>Gets the estimated length of the normalized form of the specified string in the `System.Text.NormalizationForm.FormC`.</summary>
  /// <param name="source">The character span to get the estimated length of the normalized form.</param>
  /// <param name="normalizationForm">The normalization form to use.</param>
  /// <exception cref="T:System.ArgumentException">The specified character span contains an invalid code point or the normalization form is invalid.</exception>
  /// <returns>The estimated length of the normalized form of the specified string.</returns>
  public static int GetNormalizedLength(ReadOnlySpan<char> source, NormalizationForm normalizationForm = 1);
}
