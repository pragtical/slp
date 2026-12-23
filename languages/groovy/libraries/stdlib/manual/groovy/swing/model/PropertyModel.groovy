import groovy.swing.model.PropertyModel;

/** Use `groovy.swing.model.PropertyModel` to access these members. */
class PropertyModel {

  /** Returns the property name represented by this model. */
  String getProperty();

  /** Returns the model that supplies the owning object for the bound property. */
  ValueModel getSourceModel();

  /** Returns the declared property type. */
  Class getType();

  /** Reads the current property value from the source object. */
  Object getValue();

  /** Indicates whether writes should be forwarded to the source property. */
  boolean isEditable();

  /** Writes a new value to the property on the current source object. */
  void setValue(Object value);

}
