using System.Diagnostics.Metrics;

/// <summary>A metrics-observable instrument that reports increasing or decreasing values when the instrument is being observed. Use this instrument to monitor the process heap size or the approximate number of items in a lock-free circular buffer, for example. To create an ObservableUpDownCounter object, use the `erload:System.Diagnostics.Metrics.Meter.CreateObservableUpDownCounter` methods.</summary>
public class ObservableUpDownCounter<T> : ObservableInstrument<T> {
}
