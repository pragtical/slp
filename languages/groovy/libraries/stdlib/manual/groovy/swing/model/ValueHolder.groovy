import groovy.swing.model.ValueHolder;

/** Use `groovy.swing.model.ValueHolder` to access these members. */
class ValueHolder {

  /** Add a PropertyChangeListener to the listener list. */
  void addPropertyChangeListener(PropertyChangeListener listener);

  /** Returns the declared value type for this holder. */
  Class getType();

  /** Returns the current stored value. */
  Object getValue();

  /** Indicates whether callers should treat this holder as writable. */
  boolean isEditable();

  /** Removes a PropertyChangeListener from the listener list. */
  void removePropertyChangeListener(PropertyChangeListener listener);

  /** Controls whether callers should treat this holder as writable. */
  void setEditable(boolean editable);

  /** Updates the current value and notifies registered listeners of the change. */
  void setValue(Object value);

}
