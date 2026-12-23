import groovy.lang.MetaClassRegistryChangeEvent;

/** Use `groovy.lang.MetaClassRegistryChangeEvent` to access these members. */
class MetaClassRegistryChangeEvent {

  /** Get the class that is updated. */
  Class getClassToUpdate();

  /** Returns the instance this event is for. */
  Object getInstance();

  /** Get the new MetaClass */
  MetaClass getNewMetaClass();

  /** Get the old MetaClass */
  MetaClass getOldMetaClass();

  /** Get the MetaClassRegistry that originates this change */
  MetaClassRegistry getRegistry();

  /** Determines if this event is for a change for a single instance or all instances of the Class. */
  boolean isPerInstanceMetaClassChange();

}
