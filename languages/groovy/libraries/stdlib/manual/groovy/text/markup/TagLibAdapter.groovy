import groovy.text.markup.TagLibAdapter;

/** Use `groovy.text.markup.TagLibAdapter` to access these members. */
class TagLibAdapter {

  /** Dispatches an unknown method call to the first registered tag library exposing a matching closure property. */
  @SuppressWarnings(value="Instanceof")Object methodMissing(String name, Object args);

  /** Instantiates and registers a tag library class. */
  @SuppressWarnings(value="UnnecessaryGetter")void registerTagLib(Class tagLibClass);

  /** Registers an already-instantiated tag library object. */
  void registerTagLib(Object tagLib);

}
