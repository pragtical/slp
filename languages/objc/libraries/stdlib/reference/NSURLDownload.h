#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSURLDownload`. Include `<Foundation/Foundation.h>`.
@interface NSURLDownload : NSObject

  /// Returns a flag saying whether the class can resume a download which was decoded with MIMEType.
  + (BOOL)canResumeDownloadDecodedWithEncodingMIMEType: (NSString *)MIMEType;

  /// Cancels the download and deletes any downloaded file.
  - (void)cancel;

  /// Returns a flag saying whether a partially downloaded file should be deleted on failure ... YES by default.
  - (BOOL)deletesFileUponFailure;

  /// Initialises the receiver and start the download process.
  - (id)initWithRequest: (NSURLRequest *)request delegate: (id)delegate;

  /// Initialises the receiver with data from a previous partial download and resumes (or restarts) the downloading process.
  - (id)initWithResumeData: (NSData *)resumeData delegate: (id)delegate path: (NSString *)path;

  /// Returns the receiver's request.
  - (NSURLRequest *)request;

  /// Returns state data of an incomplete download ... this data should be sufficient to resume/restart the download using the -initWithResumeData:delegate:path: method. Returns nil if a resume is probably impossible. NB. You need to call -setDeletesFileUponFailure: to turn off deletion if you wish to be able to resume an incomplete download.
  - (NSData *)resumeData;

  /// Sets a flag to determine if downloaded file is be deleted upon failure. This is YES by default and needs to be set to NO if you want to be able to attempt to resume a failed download.
  - (void)setDeletesFileUponFailure: (BOOL)deletesFileUponFailure;

  /// Sets the path to which the file is downloaded. May be called (once only) after initialisation of the receiver or when the delegate receives a -download:decideDestinationWithSuggestedFilename: message. Appends a number to the filename if allowOverwrite is NO and a file already exists at path. See -download:didCreateDestination: also.
  - (void)setDestination: (NSString *)path allowOverwrite: (BOOL)allowOverwrite;

@end
