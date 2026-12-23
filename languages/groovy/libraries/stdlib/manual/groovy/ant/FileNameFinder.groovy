import groovy.ant.FileNameFinder;

/** Use `groovy.ant.FileNameFinder` to access these members. */
class FileNameFinder {

  /** Finds files below the supplied base directory that match the given include pattern. */
  List<String> getFileNames(String basedir, String pattern);

  /** Finds files below the supplied base directory that match the include pattern and avoid the exclude pattern. */
  List<String> getFileNames(String basedir, String pattern, String excludesPattern);

  /** Finds files using the supplied Ant fileset arguments. */
  List<String> getFileNames(Map args);

}
