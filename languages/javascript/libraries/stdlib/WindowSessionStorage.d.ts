/**
 * Window session storage interface. Members include `sessionStorage`.
 */
declare class WindowSessionStorage {

  /**
   * The read-only `sessionStorage` property accesses a session `Storage` object for the current `origin`. `sessionStorage` is similar to `localStorage`; the difference is that while `localStorage` is partitioned by origin only, `sessionStorage` is partitioned by both origin and browser tabs (top-level browsing contexts). The data in `sessionStorage` is only kept for the duration of the page session.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/sessionStorage)
   */
  sessionStorage: Storage;
}
