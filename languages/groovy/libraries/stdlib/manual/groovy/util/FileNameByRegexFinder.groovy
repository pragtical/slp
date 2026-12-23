import groovy.util.FileNameByRegexFinder;

/** Use `groovy.util.FileNameByRegexFinder` to access these members. */
class FileNameByRegexFinder {

  /** * Finds file names under the supplied base directory. * * */
  List<String> getFileNames(String basedir, String pattern);

  /** * Finds file names under the supplied base directory. * * */
  List<String> getFileNames(String basedir, String pattern, String excludesPattern);

}
