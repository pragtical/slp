import groovy.lang.GroovyClassLoader;

/** Use `groovy.lang.GroovyClassLoader` to access these members. */
class GroovyClassLoader {

  /** adds a classpath to this classloader. */
  void addClasspath(String path);

  /** adds a URL to the classloader. */
  void addURL(URL url);

  /** Call `GroovyClassLoader.call(org.objectweb.asm.ClassVisitor classWriter, ClassNode classNode)`. */
  void call(org.objectweb.asm.ClassVisitor classWriter, ClassNode classNode);

  /** Returns the loader used to define generated classes. */
  GroovyClassLoader getDefiningClassLoader();

  /** Returns the classes defined during the current compilation callback. */
  Collection getLoadedClasses();

  /** Removes all classes from the class cache. */
  void clearCache();

  /** Closes this GroovyClassLoader and clears any caches it maintains. */
  void close();

  /** Converts an array of bytes into an instance of Class. Before the class can be used it must be resolved. */
  Class defineClass(String name, byte[] bytes);

  /** Compiles the given ClassNode returning the resulting Class. */
  Class defineClass(ClassNode classNode, String file, String newCodeBase);

  /** Generates an encoded string based on the specified characters and the defined encoding algorithm. Supported algorithms currently are "md5" and sha256". An exception is throw for an unknown algorithm or if the JVM doesn't support the algorithm. */
  String genEncodingString(CharSequence chars);

  /** Generates a unique script name for unnamed parsed sources. */
  String generateScriptName();

  /** Returns all Groovy classes loaded by this class loader. */
  Class[] getLoadedClasses();

  /** Returns the resource loader used to resolve Groovy source by script name. */
  GroovyResourceLoader getResourceLoader();

  /** Checks if this class loader has compatible CompilerConfiguration with the provided one. */
  boolean hasCompatibleConfiguration(CompilerConfiguration config);

  /** Sets the default assertion status for this class loader to false and discards any package defaults or class assertion status settings associated with the class loader. This method is provided so that class loaders can be made to ignore any command line or persistent assertion status settings and "start with a clean slate." */
  void clearAssertionStatus();

  /** * Converts an array of bytes into an instance of Class. Before the * class can be used it must be resolved. */
  Class defineClass(String name, byte[] b);

  /** Finds the resource with the specified name on the URL search path. */
  URL findResource(String name);

  /** Returns an Enumeration of URLs representing all of the resources on the URL search path having the specified name. */
  Enumeration<URL> findResources(String name);

  /** Finds the resource with the given name. A resource is some data (images, audio, text, etc) that can be accessed by class code in a way that is independent of the location of the code. */
  URL getResource(String name);

  /** Returns an input stream for reading the specified resource. If this loader is closed, then any resources opened by this method will be closed. */
  InputStream getResourceAsStream(String name);

  /** Finds all the resources with the given name. A resource is some data (images, audio, text, etc) that can be accessed by class code in a way that is independent of the location of the code. */
  Enumeration<URL> getResources(String name);

  /** Returns the creation timestamp of this inner loader. */
  long getTimeStamp();

  /** Returns the search path of URLs for loading classes and resources. This includes the original list of URLs specified to the constructor, along with any URLs subsequently appended by the addURL() method. */
  URL[] getURLs();

  /** * gets the currently set recompilation mode. null means, the * compiler configuration is used. False means no recompilation and * true means that recompilation will be done if needed. * * */
  Boolean isShouldRecompile();

  /** * Loads the class with the specified binary name. This method searches for classes in the same manner as the loadClass(String, boolean) method. It is invoked by the Java virtual machine to resolve class references. Invoking this method is equivalent to invoking loadClass(name,. */
  Class<?> loadClass(String name);

  /** * Loads a class from a file or a parent loader. This method delegates to: * */
  Class loadClass(String name, boolean lookupScriptFiles, boolean preferClassOverScript);

  /** * Loads a class from a file or a parent loader. * * */
  Class loadClass(String name, boolean lookupScriptFiles, boolean preferClassOverScript, boolean resolve);

  /** * Parses Groovy source described by a GroovyCodeSource. * * */
  Class parseClass(GroovyCodeSource codeSource);

  /** * Parses the given code source into a Java class. If there is a class file * for the given code source, then no parsing is done, instead the cached class is returned. * */
  Class parseClass(GroovyCodeSource codeSource, boolean shouldCache);

  /** * Parses the given file into a Java class capable of being run * * */
  Class parseClass(File file);

  /** * Parses Groovy source read from a Reader. * * */
  Class parseClass(Reader reader, String fileName);

  /** * Parses the given text into a Java class capable of being run * * */
  Class parseClass(String text);

  /** * Parses the given text into a Java class capable of being run * * */
  Class parseClass(String text, String fileName);

  /** Sets the desired assertion status for the named top-level class in this class loader and any nested classes contained therein. This setting takes precedence over the class loader's default assertion status, and over any applicable per-package default. This method has no effect if the named class has already been initialized. (Once a class is initialized, its assertion status cannot change.) */
  void setClassAssertionStatus(String className, boolean enabled);

  /** Sets the default assertion status for this class loader. This setting determines whether classes loaded by this class loader and initialized in the future will have assertions enabled or disabled by default. This setting may be overridden on a per-package or per-class basis by invoking setPackageAssertionStatus(String, boolean) or setClassAssertionStatus(String, boolean). */
  void setDefaultAssertionStatus(boolean enabled);

  /** Sets the package default assertion status for the named package. The package default assertion status determines the assertion status for classes initialized in the future that belong to the named package or any of its "subpackages". */
  void setPackageAssertionStatus(String packageName, boolean enabled);

  /** * Sets the resource loader used to resolve Groovy source by script name. * * */
  void setResourceLoader(GroovyResourceLoader resourceLoader);

  /** * sets if the recompilation should be enabled. There are 3 possible * values for this. Any value different from null overrides the * value from the compiler configuration. true means to recompile if needed * false means to never recompile. * * */
  void setShouldRecompile(Boolean mode);

  /** Parses the given code source into a Java class. If there is a class file for the given code source, then no parsing is done, instead the cached class is returned. */
  Class parseClass(GroovyCodeSource codeSource, boolean shouldCacheSource);

}
