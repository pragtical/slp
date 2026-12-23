import groovy.lang.ExpandoMetaClassCreationHandle;

/** Use `groovy.lang.ExpandoMetaClassCreationHandle` to access these members. */
class ExpandoMetaClassCreationHandle {

  /** Restores the default meta class creation handle for the Groovy runtime. */
  static void disable();

  /** Enables the ExpandoMetaClassCreationHandle with the registry ExpandoMetaClassCreationHandle.enable(); */
  static void enable();

  /** Checks whether the supplied expando meta class has been registered as modified. */
  boolean hasModifiedMetaClass(ExpandoMetaClass emc);

  /** Registers a modified ExpandoMetaClass with the creation handle */
  void registerModifiedMetaClass(ExpandoMetaClass emc);

}
