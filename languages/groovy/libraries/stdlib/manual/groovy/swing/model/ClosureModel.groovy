import groovy.swing.model.ClosureModel;

/** Use `groovy.swing.model.ClosureModel` to access these members. */
class ClosureModel {

  /** Returns the model that supplies the source object consumed by the closures. */
  ValueModel getSourceModel();

  /** Returns the declared value type for this derived model. */
  Class getType();

  /** Evaluates the current source object through the read closure. */
  Object getValue();

  /** Indicates whether this model has a write closure. */
  boolean isEditable();

  /** Applies the write closure to the current source object when the model is editable. */
  void setValue(Object value);

}
