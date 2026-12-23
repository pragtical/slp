using System.Text.Encodings.Web;

/// <summary>Represents a filter that allows only certain Unicode code points.</summary>
public class TextEncoderSettings {

  /// <summary>Instantiates an empty filter (allows no code points through by default).</summary>
  public TextEncoderSettings();

  /// <summary>Instantiates a filter by cloning the allowed list of another `System.Text.Encodings.Web.TextEncoderSettings` object.</summary>
  /// <param name="other">The other `System.Text.Encodings.Web.TextEncoderSettings` object to be cloned.</param>
  public TextEncoderSettings(TextEncoderSettings other);

  /// <summary>Instantiates a filter where only the character ranges specified by `allowedRanges` are allowed by the filter.</summary>
  /// <param name="allowedRanges">The allowed character ranges.</param>
  /// <exception cref="T:System.ArgumentNullException">`allowedRanges` is `null`.</exception>
  public TextEncoderSettings(params UnicodeRange[] allowedRanges);

  /// <summary>Allows the character specified by `character` through the filter.</summary>
  /// <param name="character">The allowed character.</param>
  public void AllowCharacter(char character);

  /// <summary>Allows all characters specified by `characters` through the filter.</summary>
  /// <param name="characters">The allowed characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`characters` is `null`.</exception>
  public void AllowCharacters(params char[] characters);

  /// <summary>Allows all code points specified by `codePoints`.</summary>
  /// <param name="codePoints">The allowed code points.</param>
  /// <exception cref="T:System.ArgumentNullException">`codePoints` is `null`.</exception>
  public void AllowCodePoints(IEnumerable<int> codePoints);

  /// <summary>Allows all characters specified by `range` through the filter.</summary>
  /// <param name="range">The range of characters to be allowed.</param>
  /// <exception cref="T:System.ArgumentNullException">`range` is `null`.</exception>
  public void AllowRange(UnicodeRange range);

  /// <summary>Allows all characters specified by `ranges` through the filter.</summary>
  /// <param name="ranges">The ranges of characters to be allowed.</param>
  /// <exception cref="T:System.ArgumentNullException">`ranges` is `null`.</exception>
  public void AllowRanges(params UnicodeRange[] ranges);

  /// <summary>Resets this object by disallowing all characters.</summary>
  public void Clear();

  /// <summary>Disallows the character `character` through the filter.</summary>
  /// <param name="character">The disallowed character.</param>
  public void ForbidCharacter(char character);

  /// <summary>Disallows all characters specified by `characters` through the filter.</summary>
  /// <param name="characters">The disallowed characters.</param>
  /// <exception cref="T:System.ArgumentNullException">`characters` is `null`.</exception>
  public void ForbidCharacters(params char[] characters);

  /// <summary>Disallows all characters specified by `range` through the filter.</summary>
  /// <param name="range">The range of characters to be disallowed.</param>
  /// <exception cref="T:System.ArgumentNullException">`range` is `null`.</exception>
  public void ForbidRange(UnicodeRange range);

  /// <summary>Disallows all characters specified by `ranges` through the filter.</summary>
  /// <param name="ranges">The ranges of characters to be disallowed.</param>
  /// <exception cref="T:System.ArgumentNullException">`ranges` is `null`.</exception>
  public void ForbidRanges(params UnicodeRange[] ranges);

  /// <summary>Gets an enumerator of all allowed code points.</summary>
  /// <returns>The enumerator of allowed code points.</returns>
  public IEnumerable<int> GetAllowedCodePoints();
}
