import groovy.lang.MetaClassRegistry;

/** Use `groovy.lang.MetaClassRegistry` to access these members. */
class MetaClassRegistry {

  /** Adds a metaclass change listener for constant metaclasses */
  void addMetaClassRegistryChangeEventListener(MetaClassRegistryChangeEventListener listener);

  /** Adds a metaclass change listener for constant metaclasses. This listener cannot be removed! */
  void addNonRemovableMetaClassRegistryChangeEventListener(MetaClassRegistryChangeEventListener listener);

  /** The main function of the registry If a metaclass exists then return it otherwise create one, put it in the registry and return it */
  MetaClass getMetaClass(Class theClass);

  /** Retrieves the MetaClassCreationHandle that is responsible for constructing MetaClass instances */
  MetaClassRegistry.MetaClassCreationHandle getMetaClassCreationHandler();

  /** Returns all registered class change listener for constant metaclasses. */
  MetaClassRegistryChangeEventListener[] getMetaClassRegistryChangeEventListeners();

  /** Gets a snapshot of the current constant metaclasses and returns it as Iterator. Modifications done using this Iterator will not cause a ConcurrentModificationException. If a MetaClass is removed using this Iterator, then the MetaClass will only be removed if the MetaClass was not replaced by another MetaClass in the meantime. If a MetaClass is added while using this Iterator, then it will be part of the Iteration. If a MetaClass replaces another constant metaclass, then the Iteration might show two metaclasses for the same class. */
  Iterator iterator();

  /** Creates a metaclass implementation for theClass. */
  final MetaClass create(Class theClass, MetaClassRegistry registry);

  /** Returns whether custom metaclasses are disabled. */
  boolean isDisableCustomMetaClassLookup();

  /** Set flag saying to disable lookup of custom metaclasses It's enough to call this method only once in your application for handle which was set in to registry as every new handle will inherit this property */
  void setDisableCustomMetaClassLookup(boolean disableCustomMetaClassLookup);

  /** Removes a cached MetaClass from the registry */
  void removeMetaClass(Class theClass);

  /** Removes a metaclass change listener for constant metaclasses */
  void removeMetaClassRegistryChangeEventListener(MetaClassRegistryChangeEventListener listener);

  /** Adds a metaclass to the registry for the given class */
  void setMetaClass(Class theClass, MetaClass theMetaClass);

  /** Sets the MetaClassCreationHandle instance that is responsible for constructing instances */
  void setMetaClassCreationHandle(MetaClassRegistry.MetaClassCreationHandle handle);

}
