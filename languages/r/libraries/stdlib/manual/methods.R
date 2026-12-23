#' R standard package `methods`. Qualify exported names with `methods::`.
`methods` <- new.env()

  #' These functions return or set information about the individual slots in an object.
  .hasSlot <- function(object, name) NULL

  #' These functions return or set information about the individual slots in an object.
  .slotNames <- function(x) NULL

  #' Coerce an object to a given class.
  as <- function(object, Class, strict=TRUE, ext) NULL

  #' Coerce an object to a given class.
  as <- function(object, Class) NULL

  #' A call to callGeneric can only appear inside a method definition. It then results in a call to the current generic function. The value of that call is the value of callGeneric. While it can be called from any method, it is useful and typically used in methods for group generic functions.
  callGeneric <- function(...) NULL

  #' Test if an object can be coerced to a given S4 class. Maybe useful inside if() to ensure that calling as(object, Class) will find a method.
  canCoerce <- function(object, Class) NULL

  #' Combine two matrix-like R objects by columns (cbind2) or rows (rbind2). These are (S4) generic functions with default methods.
  cbind2 <- function(x, y, ...) NULL

  #' Given a vector of class names or a list of class definitions, the function returns an adjacency matrix of the superclasses of these classes; that is, a matrix with class names as the row and column names and with element [i, j] being 1 if the class in column j is a direct superclass of the class in row i, and 0 otherwise.
  classesToAM <- function(classes, includeSubclasses = FALSE, abbreviate = 2) NULL

  #' The function className() generates a valid references to a class, including the name of the package containing the class definition. The object returned, from class "className", is the unambiguous way to refer to a class, for example when calling setMethod, just in case multiple definitions of the class exist.
  className <- function(class, package) NULL

  #' Definitions of functions and/or methods from a source file are inserted into a package, using the trace mechanism. Typically, this allows testing or debugging modified versions of a few functions without reinstalling a large package.
  evalSource <- function(source, package = "", lock = TRUE, cache = FALSE) NULL

  #' Functions to test inheritance relationships between an object and a class or between two classes (extends).
  extends <- function(class1, class2, maybe = TRUE, fullInfo = FALSE) NULL

  #' Functions to find classes: isClass tests for a class; findClass returns the name(s) of packages containing the class; getClasses returns the names of all the classes in an environment, typically a namespace. To examine the definition of a class, use getClass.
  findClass <- function(Class, where, unique = "") NULL

  #' The function findMethods converts the methods defined in a table for a generic function (as used for selection of methods) into a list, for study or display. The list is actually from the class listOfMethods (see the section describing the class, below).
  findMethods <- function(f, where, classes = character(), inherited = FALSE, package = "") NULL

  #' The function selectMethod() returns the method that would be selected for a call to function f if the arguments had classes as specified by signature. Failing to find a method is an error, unless argument optional = TRUE, in which case NULL is returned.
  getMethod <- function(f, signature = character(), where, optional = FALSE, mlist, fdef) NULL

  #' The functions below produce the package associated with a particular environment or position on the search list, or of the package containing a particular function. They are primarily used to support computations that need to differentiate objects on multiple packages.
  getPackageName <- function(where, create = TRUE) NULL

  #' These functions return or set information about the individual slots in an object.
  getSlots <- function(x) NULL

  #' Returns TRUE if name corresponds to an argument in the call, either a formal argument to the function, or a component of ..., and FALSE otherwise.
  hasArg <- function(name) NULL

  #' The implicit generic mechanism stores generic versions of functions in a table in a package. The package does not want the current version of the function to be a generic, however, and retains the non-generic version.
  implicitGeneric <- function(name, where, generic) NULL

  #' For a class (or class definition, see getClass and the description of class classRepresentation), give the names which are inherited from “above”, i.e., super classes, rather than by this class' definition itself.
  inheritedSlotNames <- function(Class, where = topenv(parent.frame())) NULL

  #' A call to new returns a newly allocated object from the class identified by the first argument. This call in turn calls the method for the generic function initialize corresponding to the specified class, passing the ... arguments to this method. In the default method for initialize(), named arguments provide values for the corresponding slots and unnamed arguments must be objects from superclasses of this class.
  initialize <- function(.Object, ...) NULL

  #' Functions to test inheritance relationships between an object and a class or between two classes (extends).
  is <- function(object, class2) NULL

  #' These functions check for either a method or a class that has been sealed when it was defined, and which therefore cannot be re-defined.
  isSealedMethod <- function(f, signature, fdef, where) NULL

  #' This function writes a source file containing a call to setMethod to define a method for the generic function and signature supplied. By default the method definition is in line in the call, but can be made an external (previously assigned) function.
  method.skeleton <- function(generic, signature, file, external = FALSE, where) NULL

  #' These functions create and manipulate MethodsList objects, the objects formerly used in R to store methods for dispatch. Use of these objects is deprecated since R 3.2.0, as it will rarely be a good idea. Where methods dispatch is to be studied, see selectMethod. For computations that iterate over methods or over method signatures, see findMethods, which returns a linearized methods list to hold method definitions, usually more convenient for iteration than the recursive MethodsList objects.
  MethodsList <- function(.ArgName, ...) NULL

  #' A call to new returns a newly allocated object from the class identified by the first argument. This call in turn calls the method for the generic function initialize corresponding to the specified class, passing the ... arguments to this method. In the default method for initialize(), named arguments provide values for the corresponding slots and unnamed arguments must be objects from superclasses of this class.
  new <- function(Class, ...) NULL

  #' Assembles all relevant slot and method information for a class, with minimal markup for Rd processing; no QC facilities at present.
  promptClass <- function(clName, filename = NULL, type = "class", keywords = "classes", where = topenv(parent.frame()), generatorName = clName) NULL

  #' Generates a shell of documentation for the methods of a generic function.
  promptMethods <- function(f, filename = NULL, methods) NULL

  #' These are old utility functions to construct, respectively a list designed to represent the slots and superclasses and a list of prototype specifications. The representation() function is no longer useful, since the arguments slots and contains to setClass are now recommended.
  prototype <- function(...) NULL

  #' Combine two matrix-like R objects by columns (cbind2) or rows (rbind2). These are (S4) generic functions with default methods.
  rbind2 <- function(x, y, ...) NULL

  #' Remove the method for a given function and signature. Obsolete for ordinary applications: Method definitions in a package should never need to remove methods and it's very bad practice to remove methods that were defined in other packages.
  removeMethod <- function(f, signature, where) NULL

  #' These are old utility functions to construct, respectively a list designed to represent the slots and superclasses and a list of prototype specifications. The representation() function is no longer useful, since the arguments slots and contains to setClass are now recommended.
  representation <- function(...) NULL

  #' A regular (S4) class may contain an S3 class, if that class has been registered (by calling setOldClass). The functions described here provide information about contained S3 classes. See the section ‘Functions’.
  S3Part <- function(object, strictS3 = FALSE, S3Class) NULL

  #' A regular (S4) class may contain an S3 class, if that class has been registered (by calling setOldClass). The functions described here provide information about contained S3 classes. See the section ‘Functions’.
  S3Part <- function(object, strictS3 = FALSE, needClass = ) NULL

  #' Return superclasses of ClassDef, possibly only non-virtual or direct or simple ones.
  selectSuperClasses <- function(Class, dropVirtual = FALSE, namesOnly = TRUE, directOnly = TRUE, simpleOnly = directOnly, where = topenv(parent.frame())) NULL

  #' A call to setAs defines a method for coercing an object of class from to class to. The methods will then be used by calls to as for objects with class from, including calls that replace part of the object.
  setAs <- function(from, to, def, replace, where = topenv(parent.frame())) NULL

  #' Create a class definition and return a generator function to create objects from the class. Typical usage will be of the style:
  setClass <- function(Class, representation, prototype, contains=character(), validity, access, where, version, sealed, package, S3methods = FALSE, slots) NULL

  #' A class may be defined as the union of other classes; that is, as a virtual class defined as a superclass of several other classes. Class unions are useful in method signatures or as slots in other classes, when we want to allow one of several classes to be supplied.
  setClassUnion <- function(name, members, where) NULL

  #' Create a generic version of the named function so that methods may be defined for it. A call to setMethod will call setGeneric automatically if applied to a non-generic function.
  setGeneric <- function(name, def= , group=list(), valueClass=character(), where= , package= , signature= , useAsDefault= , genericFunction= , simpleInheritanceOnly = ) NULL

  #' The setGroupGeneric function behaves like setGeneric except that it constructs a group generic function, differing in two ways from an ordinary generic function. First, this function cannot be called directly, and the body of the function created will contain a stop call with this information. Second, the group generic function contains information about the known members of the group, used to keep the members up to date when the group definition changes, through changes in the search list or direct specification of methods, etc.
  setGroupGeneric <- function(name, def= , group=list(), valueClass=character(), knownMembers=list(), package= , where= ) NULL

  #' setIs is an explicit alternative to the contains= argument to setClass. It is only needed to create relations with explicit test or coercion. These have not proved to be of much practical value, so this function should not likely be needed in applications.
  setIs <- function(class1, class2, test=NULL, coerce=NULL, replace=NULL, by = character(), where = topenv(parent.frame()), classDef =, extensionObject = NULL, doComplete = TRUE) NULL

  #' These functions provide a mechanism for packages to specify computations to be done during the loading of a package namespace. Such actions are a flexible way to provide information only available at load time (such as locations in a dynamically linked library).
  setLoadActions <- function(..., .where=) NULL

  #' Create a method for a generic function, corresponding to a signature of classes for the arguments. Standard usage will be of the form:
  setMethod <- function(f, signature=character(), definition, where = topenv(parent.frame()), valueClass = NULL, sealed = FALSE) NULL

  #' Register an old-style (a.k.a. ‘S3’) class as a formally defined class. Simple usage will be of the form:
  setOldClass <- function(Classes, prototype, where, test = FALSE, S4Class) NULL

  #' Display the object, by printing, plotting or whatever suits its class. This function exists to be specialized by methods. The default method calls showDefault.
  show <- function(object) NULL

  #' Show a summary of the methods for one or more generic functions, possibly restricted to those involving specified classes.
  showMethods <- function(f = character(), where = topenv(parent.frame()), classes = NULL, includeDefs = FALSE, inherited = !includeDefs, showEmpty, printTo = stdout(), fdef) NULL

  #' These functions return or set information about the individual slots in an object.
  slot <- function(object, name) NULL

  #' These functions return or set information about the individual slots in an object.
  slot <- function(object, name, check = TRUE) NULL

  #' These functions return or set information about the individual slots in an object.
  slotNames <- function(x) NULL

  #' A set of distinct inherited signatures is generated to test inheritance for all the methods of a specified generic function. If method selection is ambiguous for some of these, a summary of the ambiguities is attached to the returned object. This test should be performed by package authors before releasing a package.
  testInheritedMethods <- function(f, signatures, test = TRUE, virtual = FALSE, groupMethods = TRUE, where = .GlobalEnv) NULL

  #' validObject() tests the validity of object related to its class definition; specifically, it checks that all slots specified in the class definition are present and that the object in the slot is from the required class or a subclass of that class.
  validObject <- function(object, test = FALSE, complete = FALSE) NULL
