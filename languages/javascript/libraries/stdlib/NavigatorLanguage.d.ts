/**
 * Navigator language interface. Members include `language` and `languages`.
 */
declare class NavigatorLanguage {

  /**
   * The `language` read-only property of the `Navigator` interface returns a string representing the preferred language of the user, usually the language of the browser UI.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/language)
   */
  language: string;

  /**
   * The `languages` read-only property of the `Navigator` interface returns an array of strings representing the user's preferred languages. The language is described using a `BCP 47 language tag`. In the returned array they are ordered by preference with the most preferred language first.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/languages)
   */
  languages: ReadonlyArray<string>;
}
