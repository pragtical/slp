import groovy.swing.binding.JListSelectedElementBinding;

/** Use `groovy.swing.binding.JListSelectedElementBinding` to access these members. */
class JListSelectedElementBinding {

  /** Returns the list currently bound to this synthetic selection binding. */
  @SynchronizedJList getBoundList();

  /** Updates the target when the list selection model instance changes. */
  void propertyChange(PropertyChangeEvent event);

  /** Sets the list currently bound to this synthetic selection binding. */
  @Synchronizedvoid setBoundList(JList boundList);

  /** Sets the target binding to receive synthetic selection updates. */
  void setTargetBinding(TargetBinding target);

  /** Starts listening to selection model replacement and selection changes. */
  @Synchronizedvoid syntheticBind();

  /** Stops listening to selection model replacement and selection changes. */
  @Synchronizedvoid syntheticUnbind();

  /** Updates the target when the list selection changes. */
  void valueChanged(ListSelectionEvent e);

}
