using System.Diagnostics.Metrics;

/// <summary>Represents a metrics-observable instrument that reports monotonically increasing values when the instrument is being observed, for example, CPU time (for different processes, threads, user mode, or kernel mode). Call `erload:System.Diagnostics.Metrics.Meter.CreateObservableCounter` to create the observable counter object.</summary>
public class ObservableCounter<T> : ObservableInstrument<T> {
}
