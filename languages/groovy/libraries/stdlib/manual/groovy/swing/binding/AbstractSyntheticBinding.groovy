import groovy.swing.binding.AbstractSyntheticBinding;

/** Use `groovy.swing.binding.AbstractSyntheticBinding` to access these members. */
class AbstractSyntheticBinding {

  /** Installs the synthetic listeners if this binding is not already active. */
  void bind();

  /** Reinstalls the synthetic listeners when the binding is already active. */
  void rebind();

  /** Validates and stores the source binding for this synthetic property. */
  void setSourceBinding(SourceBinding source);

  /** Stores the target binding that receives propagated updates. */
  void setTargetBinding(TargetBinding target);

  /** Removes the synthetic listeners if this binding is currently active. */
  void unbind();

}
