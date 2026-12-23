#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSProcessInfo`. Include `<Foundation/Foundation.h>`.
@interface NSProcessInfo : NSObject

  /// Obsolete ... the GSInitializeProcess() function has the same effect and can be called more easily from other languages (particularly C).
  + (void)initializeWithArguments: (char**)argv count: (int)argc environment: (char**)env;

  /// Returns the shared NSProcessInfo object for the current process.
  + (NSProcessInfo*)processInfo;

  /// Returns the number of CPUs or Cores actively on the running device
  - (NSUInteger)activeProcessorCount;

  /// Returns an array containing the arguments supplied to start this process. NB. In GNUstep, any arguments of the form --GNU-Debug=... are not included in this array ... they are part of the debug mechanism, and are hidden so that setting debug variables will not effect the normal operation of the program. Please note, the special --GNU-Debug=... syntax differs from that which is used to specify values for the [NSUserDefaults] system. User defaults are set on the command line by specifying the default name (with a leading hyphen) as one argument, and the default value as the following argument. The arguments used to set user defaults are present in the array returned by this method.
  - (NSArray*)arguments;

  /// Returns a dictionary giving the environment variables which were provided for the process to use.
  - (NSDictionary*)environment;

  /// Returns a string which may be used as a globally unique identifier. The string contains the host name, the process ID, a timestamp and a counter. The first three values identify the process in which the string is generated, while the fourth ensures that multiple strings generated within the same process are unique.
  - (NSString*)globallyUniqueString;

  /// Returns the name of the machine on which this process is running.
  - (NSString*)hostName;

  /// Return a number representing the operating system type. The known types are listed in the header file, but not all of the listed types are actually implemented ... some are present for MacOS-X compatibility only. NSWindowsNTOperatingSystem - used for Windows NT, and later NSWindows95OperatingSystem - probably never to be implemented NSSolarisOperatingSystem - used for Sun Solaris NSHPUXOperatingSystem - used for HP/UX NSMACHOperatingSystem - MacOSX and perhaps Hurd in future? NSSunOSOperatingSystem - Used for Sun Sun/OS NSOSF1OperatingSystem - Used for OSF/1 (probably obsolete) GSGNULinuxOperatingSystem - the GNUstep 'standard' GSBSDOperatingSystem - BSD derived operating systems GSBeperatingSystem - Used for Be-OS (probably obsolete) GSCygwinOperatingSystem - cygwin unix-like environment
  - (NSUInteger)operatingSystem;

  /// Return a human readable string representing the operating system type. The supported types are - NSWindowsNTOperatingSystem - used for Windows NT, and later NSWindows95OperatingSystem - probably never to be implemented NSSolarisOperatingSystem - used for Sun Solaris NSHPUXOperatingSystem - used for HP/UX NSMACHOperatingSystem - MacOSX and perhaps Hurd in future? NSSunOSOperatingSystem - Used for Sun Sun/OS NSOSF1OperatingSystem - Used for OSF/1 (probably obsolete) GSGNULinuxOperatingSystem - the GNUstep 'standard' GSBSDOperatingSystem - BSD derived operating systems GSBeperatingSystem - Used for Be-OS (probably obsolete) GSCygwinOperatingSystem - cygwin unix-like environment
  - (NSString*)operatingSystemName;

  /// Returns a human readable version string for the current operating system version.
  - (NSString *)operatingSystemVersionString;

  /// Amount of physical Memory
  - (unsigned long long)physicalMemory;

  /// Returns the process identifier number which uniquely identifies this process on this machine.
  - (int)processIdentifier;

  /// Returns the process name for this process. This may have been set using the -setProcessName: method, or may be the default process name (the file name of the binary being executed).
  - (NSString*)processName;

  /// Returns the number of CPUs or Cores detected on the device
  - (NSUInteger)processorCount;

  /// Set the file to which NSLog output should be directed. Returns YES on success, NO on failure. By default logging goes to standard error.
  - (BOOL)setLogFile: (NSString*)path;

  /// Change the name of the current process to newName.
  - (void)setProcessName: (NSString*)newName;

  /// Changes the environment variables returned by this process info instance and if possible also changes the underlying process environment variables available to other libraries. Returns YES if the lower level environment was changed as well as the environment dictionary of the receiver.
  - (BOOL)setValue: (NSString*)string inEnvironment: (NSString*)key;

@end
