using System.Collections.Specialized;

/// <summary>Provides data for the `System.Collections.Specialized.INotifyCollectionChanged.CollectionChanged` event.</summary>
public class NotifyCollectionChangedEventArgs : EventArgs {

  /// <summary>Gets the action that caused the event.</summary>
  /// <returns>A `System.Collections.Specialized.NotifyCollectionChangedAction` value that describes the action that caused the event.</returns>
  public NotifyCollectionChangedAction Action { get; }

  /// <summary>Gets the list of new items involved in the change.</summary>
  /// <returns>The list of new items involved in the change.</returns>
  public IList NewItems { get; }

  /// <summary>Gets the index at which the change occurred.</summary>
  /// <returns>The zero-based index at which the change occurred.</returns>
  public int NewStartingIndex { get; }

  /// <summary>Gets the list of items affected by a `System.Collections.Specialized.NotifyCollectionChangedAction.Replace`, Remove, or Move action.</summary>
  /// <returns>The list of items affected by a `System.Collections.Specialized.NotifyCollectionChangedAction.Replace`, Remove, or Move action.</returns>
  public IList OldItems { get; }

  /// <summary>Gets the index at which a `System.Collections.Specialized.NotifyCollectionChangedAction.Move`, Remove, or Replace action occurred.</summary>
  /// <returns>The zero-based index at which a `System.Collections.Specialized.NotifyCollectionChangedAction.Move`, Remove, or Replace action occurred.</returns>
  public int OldStartingIndex { get; }

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a `System.Collections.Specialized.NotifyCollectionChangedAction.Reset` change.</summary>
  /// <param name="action">The action that caused the event. This must be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Reset`.</param>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a multi-item change.</summary>
  /// <param name="action">The action that caused the event. This can be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Reset`, `System.Collections.Specialized.NotifyCollectionChangedAction.Add`, or `System.Collections.Specialized.NotifyCollectionChangedAction.Remove`.</param>
  /// <param name="changedItems">The items that are affected by the change.</param>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, IList changedItems);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a multi-item `System.Collections.Specialized.NotifyCollectionChangedAction.Replace` change.</summary>
  /// <param name="action">The action that caused the event. This can only be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Replace`.</param>
  /// <param name="newItems">The new items that are replacing the original items.</param>
  /// <param name="oldItems">The original items that are replaced.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Replace.</exception>
  /// <exception cref="T:System.ArgumentNullException">If `oldItems` or `newItems` is null.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, IList newItems, IList oldItems);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a multi-item `System.Collections.Specialized.NotifyCollectionChangedAction.Replace` change.</summary>
  /// <param name="action">The action that caused the event. This can only be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Replace`.</param>
  /// <param name="newItems">The new items that are replacing the original items.</param>
  /// <param name="oldItems">The original items that are replaced.</param>
  /// <param name="startingIndex">The index of the first item of the items that are being replaced.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Replace.</exception>
  /// <exception cref="T:System.ArgumentNullException">If `oldItems` or `newItems` is null.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, IList newItems, IList oldItems, int startingIndex);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a multi-item change or a `System.Collections.Specialized.NotifyCollectionChangedAction.Reset` change.</summary>
  /// <param name="action">The action that caused the event. This can be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Reset`, `System.Collections.Specialized.NotifyCollectionChangedAction.Add`, or `System.Collections.Specialized.NotifyCollectionChangedAction.Remove`.</param>
  /// <param name="changedItems">The items affected by the change.</param>
  /// <param name="startingIndex">The index where the change occurred.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Reset, Add, or Remove, if `action` is Reset and either `changedItems` is not null or `startingIndex` is not -1, or if action is Add or Remove and `startingIndex` is less than -1.</exception>
  /// <exception cref="T:System.ArgumentNullException">If `action` is Add or Remove and `changedItems` is null.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, IList changedItems, int startingIndex);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a multi-item `System.Collections.Specialized.NotifyCollectionChangedAction.Move` change.</summary>
  /// <param name="action">The action that caused the event. This can only be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Move`.</param>
  /// <param name="changedItems">The items affected by the change.</param>
  /// <param name="index">The new index for the changed items.</param>
  /// <param name="oldIndex">The old index for the changed items.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Move or `index` is less than 0.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, IList changedItems, int index, int oldIndex);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a one-item change.</summary>
  /// <param name="action">The action that caused the event. This can be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Reset`, `System.Collections.Specialized.NotifyCollectionChangedAction.Add`, or `System.Collections.Specialized.NotifyCollectionChangedAction.Remove`.</param>
  /// <param name="changedItem">The item that is affected by the change.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Reset, Add, or Remove, or if `action` is Reset and `changedItem` is not null.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, object changedItem);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a one-item change.</summary>
  /// <param name="action">The action that caused the event. This can be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Reset`, `System.Collections.Specialized.NotifyCollectionChangedAction.Add`, or `System.Collections.Specialized.NotifyCollectionChangedAction.Remove`.</param>
  /// <param name="changedItem">The item that is affected by the change.</param>
  /// <param name="index">The index where the change occurred.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Reset, Add, or Remove, or if `action` is Reset and either `changedItem` is not null or `index` is not -1.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, object changedItem, int index);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a one-item `System.Collections.Specialized.NotifyCollectionChangedAction.Move` change.</summary>
  /// <param name="action">The action that caused the event. This can only be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Move`.</param>
  /// <param name="changedItem">The item affected by the change.</param>
  /// <param name="index">The new index for the changed item.</param>
  /// <param name="oldIndex">The old index for the changed item.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Move or `index` is less than 0.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, object changedItem, int index, int oldIndex);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a one-item `System.Collections.Specialized.NotifyCollectionChangedAction.Replace` change.</summary>
  /// <param name="action">The action that caused the event. This can only be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Replace`.</param>
  /// <param name="newItem">The new item that is replacing the original item.</param>
  /// <param name="oldItem">The original item that is replaced.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Replace.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, object newItem, object oldItem);

  /// <summary>Initializes a new instance of the `System.Collections.Specialized.NotifyCollectionChangedEventArgs` class that describes a one-item `System.Collections.Specialized.NotifyCollectionChangedAction.Replace` change.</summary>
  /// <param name="action">The action that caused the event. This can be set to `System.Collections.Specialized.NotifyCollectionChangedAction.Replace`.</param>
  /// <param name="newItem">The new item that is replacing the original item.</param>
  /// <param name="oldItem">The original item that is replaced.</param>
  /// <param name="index">The index of the item being replaced.</param>
  /// <exception cref="T:System.ArgumentException">If `action` is not Replace.</exception>
  public NotifyCollectionChangedEventArgs(NotifyCollectionChangedAction action, object newItem, object oldItem, int index);
}
