/**
 * Window local storage interface. Members include `localStorage`.
 */
declare class WindowLocalStorage {

  /**
   * The `localStorage` read-only property of the `window` interface allows you to access a `Storage` object for the `Document`'s `origin`; the stored data is saved across browser sessions.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/localStorage)
   */
  localStorage: Storage;
}
