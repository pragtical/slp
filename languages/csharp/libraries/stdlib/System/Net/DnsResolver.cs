using System.Net;

/// <summary>Use `DnsResolver` from `System.Net.DnsResolver`.</summary>
public class DnsResolver {

  /// <summary>Call `new DnsResolver()`.</summary>
  public DnsResolver();

  /// <summary>Call `new DnsResolver(options)`.</summary>
  public DnsResolver(DnsResolverOptions options);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `DisposeAsync()` to obtain a `ValueTask` value.</summary>
  public ValueTask DisposeAsync();

  /// <summary>Call `ResolveAddresses(name)` to obtain a `DnsResult&lt;AddressRecord&gt;` value.</summary>
  public DnsResult<AddressRecord> ResolveAddresses(string name);

  /// <summary>Call `ResolveAddresses(name, addressFamily)` to obtain a `DnsResult&lt;AddressRecord&gt;` value.</summary>
  public DnsResult<AddressRecord> ResolveAddresses(string name, AddressFamily addressFamily);

  /// <summary>Call `ResolveAddressesAsync(name, addressFamily, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;AddressRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<AddressRecord>> ResolveAddressesAsync(string name, AddressFamily addressFamily, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolveAddressesAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;AddressRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<AddressRecord>> ResolveAddressesAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolveCName(name)` to obtain a `DnsResult&lt;CNameRecord&gt;` value.</summary>
  public DnsResult<CNameRecord> ResolveCName(string name);

  /// <summary>Call `ResolveCNameAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;CNameRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<CNameRecord>> ResolveCNameAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolveMx(name)` to obtain a `DnsResult&lt;MxRecord&gt;` value.</summary>
  public DnsResult<MxRecord> ResolveMx(string name);

  /// <summary>Call `ResolveMxAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;MxRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<MxRecord>> ResolveMxAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolveNs(name)` to obtain a `DnsResult&lt;NsRecord&gt;` value.</summary>
  public DnsResult<NsRecord> ResolveNs(string name);

  /// <summary>Call `ResolveNsAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;NsRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<NsRecord>> ResolveNsAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolvePtr(address)` to obtain a `DnsResult&lt;PtrRecord&gt;` value.</summary>
  public DnsResult<PtrRecord> ResolvePtr(IPAddress address);

  /// <summary>Call `ResolvePtr(name)` to obtain a `DnsResult&lt;PtrRecord&gt;` value.</summary>
  public DnsResult<PtrRecord> ResolvePtr(string name);

  /// <summary>Call `ResolvePtrAsync(address, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;PtrRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<PtrRecord>> ResolvePtrAsync(IPAddress address, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolvePtrAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;PtrRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<PtrRecord>> ResolvePtrAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolveSrv(name)` to obtain a `DnsResult&lt;SrvRecord&gt;` value.</summary>
  public DnsResult<SrvRecord> ResolveSrv(string name);

  /// <summary>Call `ResolveSrvAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;SrvRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<SrvRecord>> ResolveSrvAsync(string name, CancellationToken cancellationToken = default);

  /// <summary>Call `ResolveTxt(name)` to obtain a `DnsResult&lt;TxtRecord&gt;` value.</summary>
  public DnsResult<TxtRecord> ResolveTxt(string name);

  /// <summary>Call `ResolveTxtAsync(name, cancellationToken)` to obtain a `Task&lt;DnsResult&lt;TxtRecord&gt;&gt;` value.</summary>
  public Task<DnsResult<TxtRecord>> ResolveTxtAsync(string name, CancellationToken cancellationToken = default);
}
