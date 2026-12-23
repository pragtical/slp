#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSTask`. Include `<Foundation/Foundation.h>`.
@interface NSTask : NSObject

  /// Creates and launches a task, returning an autoreleased task object. Supplies the path to the executable and an array of argument. The task inherits the parents environment and I/O.
  + (NSTask*)launchedTaskWithLaunchPath: (NSString*)path arguments: (NSArray*)args;

  /// Querying task parameters.
  - (NSArray*)arguments;

  /// Returns the working directory set for the task.
  - (NSString*)currentDirectoryPath;

  /// Returns the environment set for the task.
  - (NSDictionary*)environment;

  /// Handling a task.
  - (void)interrupt;

  /// Obtaining task state
  - (BOOL)isRunning;

  /// Launches the task. Raises an NSInvalidArgumentException if the launch path is not set or if the subtask cannot be started for some reason (eg. the executable does not exist or the task has already been launched). The actual launching is done in a concrete subclass; this method just takes care of actions common to all subclasses.
  - (void)launch;

  /// Returns the launch path set for the task.
  - (NSString*)launchPath;

  /// Returns the number identifying the child process on this system.
  - (int)processIdentifier;

  /// Sends a cont signal to the receiver and any subtasks. If the task has not been launched, raises an NSInvalidArgumentException.
  - (BOOL)resume;

  /// Setting task parameters.
  - (void)setArguments: (NSArray*)args;

  /// Sets the home directory in which the task is to be run. The default is the parent processes directory. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException.
  - (void)setCurrentDirectoryPath: (NSString*)path;

  /// Sets the environment variables for the task to be run. The default is the parent processes environment. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException.
  - (void)setEnvironment: (NSDictionary*)env;

  /// Sets the path to the executable file to be run. There is no default for this - you must set the launch path. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException.
  - (void)setLaunchPath: (NSString*)path;

  /// Sets the standard error stream for the task. This is normally a writable NSFileHandle object. If this is an NSPipe, the write end of the pipe is automatically closed on launching. The default behavior is to inherit the parent processes stderr output. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException.
  - (void)setStandardError: (id)hdl;

  /// Sets the standard input stream for the task. This is normally a readable NSFileHandle object. If this is an NSPipe, the read end of the pipe is automatically closed on launching. The default behavior is to inherit the parent processes stdin stream. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException.
  - (void)setStandardInput: (id)hdl;

  /// Sets the standard output stream for the task. This is normally a writable NSFileHandle object. If this is an NSPipe, the write end of the pipe is automatically closed on launching. The default behavior is to inherit the parent processes stdout stream. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException.
  - (void)setStandardOutput: (id)hdl;

  /// Returns the standard error stream for the task - an NSFileHandle unless an NSPipe was passed to -setStandardError:
  - (id)standardError;

  /// Returns the standard input stream for the task - an NSFileHandle unless an NSPipe was passed to -setStandardInput:
  - (id)standardInput;

  /// Returns the standard output stream for the task - an NSFileHandle unless an NSPipe was passed to -setStandardOutput:
  - (id)standardOutput;

  /// Sends a stop signal to the receiver and any subtasks. If the task has not been launched, raises an NSInvalidArgumentException.
  - (BOOL)suspend;

  /// Sends a terminate signal to the receiver and any subtasks. If the task has not been launched, raises an NSInvalidArgumentException . Has no effect on a task that has already terminated. When a task terminates, either due to this method being called, or normal termination, an NSTaskDidTerminateNotification is posted.
  - (void)terminate;

  /// Returns the termination reason of the task. If the task has not completed running, raises an NSInvalidArgumentException.
  - (NSTaskTerminationReason)terminationReason;

  /// Returns the termination status of the task. If the task has not completed running, raises an NSInvalidArgumentException.
  - (int)terminationStatus;

  /// If the system supports it, this method sets the standard input, output, and error streams to a pseudo-terminal so that, when launched, the child task will act as if it was running interactively on a terminal. The file handles can then be used to communicate with the child. This method cannot be used after a task is launched ... it raises an NSInvalidArgumentException. The standard input, output and error streams cannot be changed after calling this method. The method returns YES on success, NO on failure.
  - (BOOL)usePseudoTerminal;

  /// Returns a validated launch path or nil. Allows for the GNUstep host/operating system, and library combination subdirectories in a path, appending them as necessary to try to locate the actual binary to be used. Checks that the binary file exists and is executable. Even tries searching the directories in the PATH environment variable to locate a binary if the original launch path set was not absolute.
  - (NSString*)validatedLaunchPath;

  /// Suspends the current thread until the task terminates, by waiting in NSRunLoop (NSDefaultRunLoopMode) for the task termination. Returns immediately if the task is not running.
  - (void)waitUntilExit;

@end
