import java.text.Normalizer;

/**
 * This class provides the method `normalize` which transforms Unicode text into an equivalent composed or decomposed form, allowing for easier sorting and searching of text.
 */
public class Normalizer {

  /**
   * Normalize a sequence of char values.
   * @param src The sequence of char values to normalize.
   * @param form The normalization form; one of `java.text.Normalizer.Form#NFC`, `java.text.Normalizer.Form#NFD`, `java.text.Normalizer.Form#NFKC`, `java.text.Normalizer.Form#NFKD`
   * @return The normalized String
   * @throws NullPointerException If `src` or `form` is null.
   */
  public static String normalize(CharSequence src, Form form);

  /**
   * Determines if the given sequence of char values is normalized.
   * @param src The sequence of char values to be checked.
   * @param form The normalization form; one of `java.text.Normalizer.Form#NFC`, `java.text.Normalizer.Form#NFD`, `java.text.Normalizer.Form#NFKC`, `java.text.Normalizer.Form#NFKD`
   * @return true if the sequence of char values is normalized; false otherwise.
   * @throws NullPointerException If `src` or `form` is null.
   */
  public static boolean isNormalized(CharSequence src, Form form);
}
