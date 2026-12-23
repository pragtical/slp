import groovy.swing.binding.JListElementsBinding;

/** Use `groovy.swing.binding.JListElementsBinding` to access these members. */
class JListElementsBinding {

  /** Updates the target when existing model items change. */
  void contentsChanged(ListDataEvent e);

  /** Updates the target when items are inserted into the model. */
  void intervalAdded(ListDataEvent e);

  /** Updates the target when items are removed from the model. */
  void intervalRemoved(ListDataEvent e);

  /** Rebinds listeners when the list model instance changes. */
  void propertyChange(PropertyChangeEvent event);

}
