import groovy.util.IFileNameFinder;

/** Use `groovy.util.IFileNameFinder` to access these members. */
class IFileNameFinder {

  /** Finds file names under the supplied base directory. */
  List<String> getFileNames(String basedir, String pattern);

  /** Finds file names under the supplied base directory. */
  List<String> getFileNames(String basedir, String pattern, String excludesPattern);

}
