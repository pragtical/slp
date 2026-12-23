#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLConnection`. Include `<Foundation/Foundation.h>`.
@interface NSURLConnection : NSObject

  /// Performs a preliminary check to see if a load of the specified request can be handled by an instance of this class. The results of this method may be invalidated by subsequent changes to the request or changes to the registered protocols etc.
  + (BOOL)canHandleRequest: (NSURLRequest *)request;

  /// Allocates and returns the autoreleased instance which it initialises using the -initWithRequest:delegate: method.
  + (NSURLConnection *)connectionWithRequest: (NSURLRequest *)request delegate: (id)delegate;

  /// Performs a synchronous load of request and returns the [NSURLResponse] in response. Returns the result of the load or nil if the load failed.
  + (NSData *)sendSynchronousRequest: (NSURLRequest *)request returningResponse: (NSURLResponse **)response error: (NSError **)error;

  /// Cancel the asynchronous load in progress (if any) for this connection.
  - (void)cancel;

  /// Initialises the receiver with the specified request (performing a deep copy so that the request does not change during loading) and delegate. This automatically initiates an asynchronous load for the request. Processing of the request is done in the thread which calls this method, so the thread must run its current run loop (in NSDefaultRunLoopMode) for processing to continue/complete. The delegate will receive callbacks informing it of the progress of the load. This method breaks with convention and retains the delegate object, releasing it when the connection finished loading, fails, or is cancelled.
  - (id)initWithRequest: (NSURLRequest *)request delegate: (id)delegate;

  /// Initialises the receiver with the specified request (performing a deep copy so that the request does not change during loading) and delegate. This automatically initiates an asynchronous load for the request if and only if startImmediately is set to YES. Processing of the request is done in the thread which calls this method, so the thread must run its current run loop (in NSDefaultRunLoopMode) for processing to continue/complete. The delegate will receive callbacks informing it of the progress of the load. This method breaks with convention and retains the delegate object, releasing it when the connection finished loading, fails, or is cancelled.
  - (id)initWithRequest: (NSURLRequest *)request delegate: (id)delegate startImmediately: (BOOL)startImmediately;

  /// Start the asynchronous load. This method is only needed if NO is passed into startImmediately when calling initWithRequest: delegate: startImmediately.
  - (void)start;

@end
