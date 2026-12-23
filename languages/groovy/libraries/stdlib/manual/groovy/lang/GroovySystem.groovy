import groovy.lang.GroovySystem;

/** Use `groovy.lang.GroovySystem` to access these members. */
class GroovySystem {

  /** Returns Groovy's global MetaClassRegistry. */
  static MetaClassRegistry getMetaClassRegistry();

  /** Returns the major and minor part of the groovy version excluding the point/patch part of the version. E.g. 3.0.0, 3.0.0-SNAPSHOT, 3.0.0-rc-1 all have 3.0 as the short version. */
  static String getShortVersion();

  /** Returns the groovy version */
  static String getVersion();

  /** Indicates whether Java meta classes are retained strongly by the runtime. */
  static boolean isKeepJavaMetaClasses();

  /** Indicates whether the legacy reflection-only runtime mode is enabled. */
  @Deprecatedpublic static boolean isUseReflection();

  /** Controls whether Java meta classes should be retained strongly by the runtime. */
  static void setKeepJavaMetaClasses(boolean keepJavaMetaClasses);

  /** This method can be used to ensure that no threaded created by a reference manager will be active. This is useful if the Groovy runtime itself is loaded through a class loader which should be disposed off. Without calling this method and if a threaded reference manager is active the class loader cannot be unloaded! Per default no threaded manager will be used. */
  static void stopThreadedReferenceManager();

}
