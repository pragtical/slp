#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLSession`. Include `<Foundation/Foundation.h>`.
@interface NSURLSession : NSObject

  /// Customization of NSURLSession occurs during creation of a new session. If you do specify a delegate, the delegate will be retained until after the delegate has been sent the URLSession:didBecomeInvalidWithError: message.
  + (NSURLSession *)sessionWithConfiguration: (NSURLSessionConfiguration *)configuration delegate: (id<NSURLSessionDelegate> _Nullable)delegate delegateQueue: (NSOperationQueue * _Nullable)queue;

  /// The configuration object used to create the session. A copy of the configuration object is made. Changes to the configuration object after the session is created have no effect.
  - (NSURLSessionConfiguration *)configuration;

  /// Creates a data task with the given request. The request may have a body stream.
  - (NSURLSessionDataTask *)dataTaskWithRequest: (NSURLRequest *)request;

  /// data task convenience methods. These methods create tasks that bypass the normal delegate calls for response and data delivery, and provide a simple cancelable asynchronous interface to receiving data. Errors will be returned in the NSURLErrorDomain, see . The delegate, if any, will still be called for authentication challenges.
  - (NSURLSessionDataTask *)dataTaskWithRequest: (NSURLRequest *)request completionHandler: (GSNSURLSessionDataCompletionHandler)completionHandler;

  /// Creates a data task to retrieve the contents of the given URL.
  - (NSURLSessionDataTask *)dataTaskWithURL: (NSURL *)url;

  /// The delegate for the session. This is the object to which delegate messages will be sent. The session keeps a strong reference to the delegate.
  - (id<NSURLSessionDelegate> _Nullable)delegate;

  /// This serial NSOperationQueue queue is used for dispatching delegate messages and completion handlers.
  - (NSOperationQueue *)delegateQueue;

  /// Creates a download task with the given request.
  - (NSURLSessionDownloadTask *)downloadTaskWithRequest: (NSURLRequest *)request;

  /// download task convenience methods. When a download successfully completes, the NSURL will point to a file that must be read or copied during the invocation of the completion routine. The file will be removed automatically.
  - (NSURLSessionDownloadTask *)downloadTaskWithRequest: (NSURLRequest *)request completionHandler: (GSNSURLSessionDownloadCompletionHandler)completionHandler;

  /// Creates a download task to download the contents of the given URL.
  - (NSURLSessionDownloadTask *)downloadTaskWithURL: (NSURL *)url;

  /// -finishTasksAndInvalidate returns immediately and existing tasks will be allowed to run to completion. New tasks may not be created. The session will continue to make delegate callbacks until URLSession:didBecomeInvalidWithError: has been issued. When invalidating a background session, it is not safe to create another background session with the same identifier until URLSession:didBecomeInvalidWithError: has been issued.
  - (void)finishTasksAndInvalidate;

  /// Deprecated: use -allTasks instead. The completion handler is called before this method returns.
  - (void)getAllTasksWithCompletionHandler: (GSNSURLSessionAllTasksCompletionHandler)completionHandler;

  /// Deprecated: use -allTasks and -tasksOfKind: instead. The completion handler is called before this method returns.
  - (void)getTasksWithCompletionHandler: (GSNSURLSessionTasksCompletionHandler)completionHandler;

  /// -invalidateAndCancel acts as -finishTasksAndInvalidate, but issues -cancel to all outstanding tasks for this session. Note task cancellation is subject to the state of the task, and some tasks may have already have completed at the time they are sent -cancel.
  - (void)invalidateAndCancel;

  /// An App-specific description of the session.
  - (NSString * _Nullable)sessionDescription;

  /// Sets an app-specific description of the session.
  - (void)setSessionDescription: (NSString *)description;

  /// Creates an upload task to upload the specified data.
  - (NSURLSessionUploadTask *)uploadTaskWithRequest: (NSURLRequest *)request fromData: (NSData *)bodyData;

  /// Creates an upload task to upload the contents of the given URL.
  - (NSURLSessionUploadTask *)uploadTaskWithRequest: (NSURLRequest *)request fromFile: (NSURL *)fileURL;

  /// Creates an upload task to upload streamed data.
  - (NSURLSessionUploadTask *)uploadTaskWithStreamedRequest: (NSURLRequest *)request;

@end
