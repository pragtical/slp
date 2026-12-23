#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLSessionTask`. Include `<Foundation/Foundation.h>`.
@interface NSURLSessionTask : NSObject

  /// Cancels the task and the ongoing transfer.
  - (void)cancel;

  /// Answers URLSession:taskNeedsNewBodyStream:. May be sent at any time and from any thread.
  - (void)resumeWithBodyStream: (NSInputStream * _Nullable)bodyStream;

  /// Answers URLSession:task:willRedirectToResponse:newRequest:. Pass the request to follow, or nil to refuse the redirection. May be sent at any time and from any thread.
  - (void)resumeWithRedirectRequest: (NSURLRequest * _Nullable)request;

  /// Answers URLSession:dataTask:didReceiveResponse:, and so is only meaningful for a data task. May be sent at any time and from any thread.
  - (void)resumeWithResponseDisposition: (NSURLSessionResponseDisposition)disposition;

  /// Sets an app-specific description of the task.
  - (void)setTaskDescription: (NSString * _Nullable)description;

  /// App-specific description of the task.
  - (NSString * _Nullable)taskDescription;

@end
