#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSBundle`. Include `<Foundation/Foundation.h>`.
@interface NSBundle : NSObject

  /// Return an array enumerating all the bundles in the application. This does not include frameworks.
  + (NSArray*)allBundles;

  /// Return an array enumerating all the frameworks in the application. This does not include normal bundles.
  + (NSArray*)allFrameworks;

  /// Returns the Android asset dir for the given path if path is in main bundle resources and the asset directory exists. The returned object must be released using the AAssetDir_close function.
  + (AAssetDir *)assetDirForPath: (NSString *)path;

  /// Returns the Android asset for the given path if path is in main bundle resources and asset exists. Uses `AASSET_MODE_UNKNOWN` to open the asset if it exists. The returned object must be released using the AAsset_close function.
  + (AAsset *)assetForPath: (NSString *)path;

  /// Returns the Android asset for the given path if path is in main bundle resources and asset exists. Uses the given mode to open the AAsset if it exists. The returned object must be released using the AAsset_close function.
  + (AAsset *)assetForPath: (NSString *)path withMode: (int)mode;

  /// Returns the native Android asset manager.
  + (AAssetManager *)assetManager;

  /// Return the bundle to which aClass belongs. If aClass was loaded from a bundle, return the bundle; if it belongs to a framework (either a framework linked into the application, or loaded dynamically), return the framework; if it belongs to a library, return the bundle for that library; in all other cases, return the main bundle. Please note that GNUstep supports plain shared libraries, while the openstep standard, and other openstep-like systems, do not; the behaviour when aClass belongs to a plain shared library is to return a bundle for that library, but might be changed. :-)
  + (NSBundle*)bundleForClass: (Class)aClass;

  /// Use +bundleForLibrary:version: instead.
  + (NSBundle*)bundleForLibrary: (NSString*)libraryName;

  /// This method is an experimental GNUstep extension, and might change. Return a bundle to access the resources for the (static or shared) library libraryName, with interface version interfaceVersion. Resources for shared libraries are stored into GNUSTEP_LIBRARY/Libraries/libraryName/Versions/interfaceVersion/Resources/; this method will search for the first such existing directory and return it. libraryName should be the name of a library without the lib prefix or any extensions; interfaceVersion is the interface version of the library (eg, it's 1.13 in libgnustep-base.so.1.13; see library.make on how to control it). Where an interface version consists of a major and minor part separated by a dot, the full version is checked first, and if no bundle is found a lookup using only the major version is performed. This method exists to provide resource bundles for libraries and has no particular relationship to the library code itsself. The named library could be a dynamic library linked in to the running program, a static library (whose code may not even exist on the host machine except where it is linked in to the program), or even a library which is not linked into the program at all (eg. where you want to share resources provided for a library you do not actually use). The bundle for the library gnustep-base is a special case ... for this bundle the -principalClass method returns [NSObject] and the -executablePath method returns the path to the gnustep-base dynamic library (if it can be found). As a general rule, library bundles are not guaranteed to return values for these methods as the library may not exist on disk.
  + (NSBundle *)bundleForLibrary: (NSString*)libraryName version: (NSString*)interfaceVersion;

  /// Returns the bundle for the specified identifier (see -bundleIdentifier) as long as the bundle has already been loaded. This never causes a bundle to be loaded.
  + (NSBundle*)bundleWithIdentifier: (NSString*)identifier;

  /// Return a bundle for the path at path. If path doesn't exist or is not readable, return nil. If you want the main bundle of an application or a tool, it's better if you use +mainBundle.
  + (NSBundle*)bundleWithPath: (NSString*)path;

  /// Return the bundle containing the resources for the executable. If the executable is an application (executable and associated resources treated as a single unit), this is the Resources subdirectory within the main application bundle (the xxx.app directory); if the executable is a tool, this is a bundle 'naturally' associated with the tool: the GNUSTEP_*_LIBRARY/Tools/Resources/{executablename} directory where '*' is the domain in which the executable is located. For instance, in the standard GNUstep filesystem layout, if the tool is installed in the local domain (GNUSTEP_LOCAL_TOOLS is /usr/GNUstep/Local/Tools, and GNUSTEP_LOCAL_LIBRARY is /usr/GNUstep/Local/Library), if the executable is /usr/GNUstep/Local/Tools/ix86/linux-gnu/gnu-gnu-gnu/Control (/usr/GNUstep/Local/Tools/Control when using a 'flattened' layout) then the tool's main bundle directory is installed as /usr/GNUstep/Local/Library/Tools/Resources/Control. Of course the resources may also be in the SYSTEM, NETWORK or USER areas of the filesystem. For alternative file system layouts see the gnustep-make documentation. For configurable overrides of the filesystem layout, see the 'GNUstep Configuration File' section in the gnustep-base documentation. NB: traditionally tools didn't have a main bundle -- this is a GNUstep extension, but it's quite nice and it's here to stay. The main bundle is where the application should put all of its resources, such as support files (images, html, rtf, txt, ...), localization tables, .gorm (.nib) files, etc. gnustep-make (/ProjectCenter) allows you to easily specify the resource files to put in the main bundle when you create an application or a tool.
  + (NSBundle*)mainBundle;

  /// Find a resource in the "Library" directory.
  + (NSString*)pathForLibraryResource: (NSString*)name ofType: (NSString*)extension inDirectory: (NSString*)bundlePath;

  /// Returns an absolute path for a resource name with the extension in the specified bundlePath. See also -pathForResource:ofType:inDirectory: for more information on searching a bundle.
  + (NSString*)pathForResource: (NSString*)name ofType: (NSString*)extension inDirectory: (NSString*)bundlePath;

  /// This method has been deprecated. Version numbers were never implemented so this method behaves exactly like +pathForResource:ofType:inDirectory:.
  + (NSString*)pathForResource: (NSString*)name ofType: (NSString*)extension inDirectory: (NSString*)bundlePath withVersion: (int)version;

  /// Returns an array of paths for all resources with the specified extension and residing in the bundlePath directory. bundlePath can be any type of directory structure, but typically it is used to search for resources in a application or framework. For example, one could search for tiff files in the MyApp.app application using [NSBundle pathsForResourcesOfType: @"tiff" inDirectory: @"MyApp.app"]. It will search in any Resources subdirectory inside bundlePath as well as the main directory for resource files. If extension is nil or empty, all resources are returned.
  + (NSArray*)pathsForResourcesOfType: (NSString*)extension inDirectory: (NSString*)bundlePath;

  /// Returns subarray of given array containing those localizations that are used to locate resources given environment and user preferences.
  + (NSArray *)preferredLocalizationsFromArray: (NSArray *)localizationsArray;

  /// Returns subarray of given array containing those localizations that are used to locate resources given environment given user preferences (which are used instead of looking up the preferences of the current user).
  + (NSArray *)preferredLocalizationsFromArray: (NSArray *)localizationsArray forPreferences: (NSArray *)preferencesArray;

  /// Sets the Java Android asset manager. The developer can call this method to enable asset loading via NSBundle.
  + (void)setJavaAssetManager: (jobject)jassetManager withJNIEnv: (JNIEnv *)env;

  /// Returns the full path to the plug-in subdirectory of the bundle.
  - (NSString *)builtInPlugInsPath;

  /// Returns the full path to the plug-in subdirectory of the bundle.
  - (NSURL *)builtInPlugInsURL;

  /// Returns the bundle identifier, as defined by the CFBundleIdentifier key in the infoDictionary
  - (NSString *)bundleIdentifier;

  /// Return the path to the bundle - an absolute path.
  - (NSString*)bundlePath;

  /// Returns the bundle version.
  - (unsigned)bundleVersion;

  /// Returns the class in the bundle with the given name. If no class of this name exists in the bundle, then Nil is returned.
  - (Class)classNamed: (NSString*)className;

  /// Cleans up the path cache for the bundle.
  - (void)cleanPathCache;

  /// Not implemented
  - (NSString*)developmentLocalization;

  /// Not implemented
  - (NSArray *)executableArchitectures;

  /// Returns the path to the executable code in the bundle
  - (NSString *)executablePath;

  /// Returns the info property list associated with the bundle. This is read from the 'Info-gnustep.plist' file (or 'Info.plist' if that does not exist) in this bundle, otherwise it is an empty dictionary.
  - (NSDictionary*)infoDictionary;

  /// Init the bundle for reading resources from path. The MacOS-X documentation says that the path must be a full path to a directory on disk. However, it (in MacOS-X) version 10.3 at least) actually accepts relative paths too. The GNUstep behavior is similar in that it accepts a relative path, but GNUstep converts it to an absolute path by referring to the current working directory when the bundle is initialised, so an absolute path is then used and a warning message is printed. On MacOS-X using a bundle initialised with a relative path will cause a crash if the current working directory is changed between the point at which the bundle was initialised and that at which it is used. If path is nil or can't be accessed, initWithPath: deallocates the receiver and returns nil. If a bundle for that path already exists, it is returned in place of the receiver (and the receiver is deallocated). If the -bundleIdentifier is not nil, and a bundle with the same identifier already exists, the existing bundle is returned in place of the receiver (and the receiver is deallocated).
  - (id)initWithPath: (NSString*)path;

  /// Returns a boolean indicating whether code for the bundle has been loaded.
  - (BOOL)isLoaded;

  /// Loads any executable code contained in the bundle into the application. Load will be called implicitly if any information about the bundle classes is requested, such as -principalClass or -classNamed:.
  - (BOOL)load;

  /// Not implemented
  - (BOOL)loadAndReturnError: (NSError **)error;

  /// Returns all the localizations in the bundle.
  - (NSArray*)localizations;

  /// Returns a localized info property list based on the preferred localization or the most appropriate localization if the preferred one cannot be found. Localization is performed using the InfoPlist table (defined in the InfoPlist.strings file of the preferred locale).
  - (NSDictionary*)localizedInfoDictionary;

  /// Returns the value for the key found in the strings file tableName, or Localizable.strings if tableName is nil. If the user default NSShowNonLocalizedStrings is set, the value of the key will be returned as an uppercase string rather than any localized equivalent found. This can be useful during development to check where a given string in the UI is "coming from".
  - (NSString*)localizedStringForKey: (NSString*)key value: (NSString*)value table: (NSString*)tableName;

  /// Not implemented
  - (id)objectForInfoDictionaryKey: (NSString *)key;

  /// Returns an absolute path for a resource name with the extension in the receivers bundle path. See -pathForResource:ofType:inDirectory:.
  - (NSString*)pathForResource: (NSString*)name ofType: (NSString*)extension;

  /// Returns an absolute path for a resource name with the extension in the specified bundlePath. Directories in the bundle are searched in the following order: root path/Resources/subPath root path/Resources/subPath/"language.lproj" root path/subPath root path/subPath/"language.lproj" where language.lproj can be any localized language directory inside the bundle. If extension is nil or empty, then the first file exactly matching name (ie with no extension) is returned.
  - (NSString*)pathForResource: (NSString*)name ofType: (NSString*)extension inDirectory: (NSString*)subPath;

  /// This is like -pathForResource:ofType:inDirectory: but returns only resources matching localizationName (preferentially), or non-localized resources.
  - (NSString*)pathForResource: (NSString*)name ofType: (NSString*)extension inDirectory: (NSString*)subPath forLocalization: (NSString*)localizationName;

  /// Returns an array of paths for all resources with the specified extension and residing in the bundlePath directory. If extension is nil or empty, all bundle resources are returned.
  - (NSArray*)pathsForResourcesOfType: (NSString*)extension inDirectory: (NSString*)subPath;

  /// This method returns the same information as -pathsForResourcesOfType:inDirectory: except that only non-localized resources and resources that match the localization localizationName are returned. The GNUstep implementation places localised resources in the array before any non-localised resources.
  - (NSArray*)pathsForResourcesOfType: (NSString*)extension inDirectory: (NSString*)subPath forLocalization: (NSString*)localizationName;

  /// Returns the list of localizations that the bundle uses to search for information. This is based on the user's preferences.
  - (NSArray*)preferredLocalizations;

  /// Not implemented
  - (BOOL)preflightAndReturnError: (NSError **)error;

  /// Returns the principal class of the bundle. This is the class specified by the NSPrincipalClass key in the Info-gnustep property list contained in the bundle. If this key or the specified class is not found, the class returned is arbitrary, although it is typically the first class compiled into the archive.
  - (Class)principalClass;

  /// Returns the full path to the private frameworks subdirectory of the bundle.
  - (NSString *)privateFrameworksPath;

  /// Returns the full path to the private frameworks subdirectory of the bundle.
  - (NSURL *)privateFrameworksURL;

  /// Returns the absolute path to the resources directory of the bundle.
  - (NSString*)resourcePath;

  /// Returns the absolute path to the resources directory of the bundle.
  - (NSURL *)resourceURL;

  /// Set the bundle version
  - (void)setBundleVersion: (unsigned)version;

  /// Not implemented
  - (BOOL)unload;

@end
