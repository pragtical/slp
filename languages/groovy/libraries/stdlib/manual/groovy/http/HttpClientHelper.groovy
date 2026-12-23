import groovy.http.HttpClientHelper;

/** Use `groovy.http.HttpClientHelper` to access these members. */
class HttpClientHelper {

  /** Execute an HTTP request synchronously. */
  Object execute(String method, String urlTemplate, String returnTypeName, Map<String, Object> pathParams, Map<String, Object> queryOrFormParams, Map<String, String> headers, Object body, int timeoutSeconds, String bodyMode, String errorTypeName);

  /** Execute an HTTP request asynchronously. */
  CompletableFuture<Object> executeAsync(String method, String urlTemplate, String returnTypeName, Map<String, Object> pathParams, Map<String, Object> queryOrFormParams, Map<String, String> headers, Object body, int timeoutSeconds, String bodyMode, String errorTypeName);

}
