/**
 * Navigator content utils interface. Members include `registerProtocolHandler`.
 */
declare class NavigatorContentUtils {

  /**
   * Available only in secure contexts.
   */
  registerProtocolHandler(scheme: string, url: string | URL): void;
}
