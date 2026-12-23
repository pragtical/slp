import groovy.lang.MetaClassRegistryChangeEventListener;

/** Use `groovy.lang.MetaClassRegistryChangeEventListener` to access these members. */
class MetaClassRegistryChangeEventListener {

  /** Called when the constant MetaClass is updated. If the new MetaClass is null, then the MetaClass is removed. Be careful, while this method is executed other updates may happen. If you want this method thread safe, you have to take care of that by yourself. */
  void updateConstantMetaClass(MetaClassRegistryChangeEvent cmcu);

}
