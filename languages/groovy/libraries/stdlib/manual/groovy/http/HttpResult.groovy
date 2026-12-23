import groovy.http.HttpResult;

/** Use `groovy.http.HttpResult` to access these members. */
class HttpResult {

  /** Parses the buffered body as HTML using jsoup when available. */
  Object getHtml();

  /** Parses the buffered body as JSON. */
  Object getJson();

  /** Parses the buffered body according to the Content-Type header when possible. */
  Object getParsed();

  /** Parses the buffered body as XML. */
  Object getXml();

}
