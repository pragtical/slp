using System.Diagnostics.Metrics;

/// <summary>Represents an observable instrument that reports non-additive values when the instrument is being observed, for example, the current room temperature. Call `erload:System.Diagnostics.Metrics.Meter.CreateObservableGauge` to create the observable counter object.</summary>
public class ObservableGauge<T> : ObservableInstrument<T> {
}
