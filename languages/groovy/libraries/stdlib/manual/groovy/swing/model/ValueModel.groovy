import groovy.swing.model.ValueModel;

/** Use `groovy.swing.model.ValueModel` to access these members. */
class ValueModel {

  /** Returns the declared value type for this model. */
  Class getType();

  /** Returns the current value exposed by this model. */
  Object getValue();

  /** Indicates whether setValue(Object) is expected to succeed. */
  boolean isEditable();

  /** Updates the current value exposed by this model. */
  void setValue(Object value);

}
