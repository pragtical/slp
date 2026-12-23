import groovy.lang.AdaptingMetaClass;

/** Use `groovy.lang.AdaptingMetaClass` to access these members. */
class AdaptingMetaClass {

  /** Returns the MetaClass that this adapter adapts */
  MetaClass getAdaptee();

  /** Sets the MetaClass adapted by this MetaClass */
  void setAdaptee(MetaClass metaClass);

}
