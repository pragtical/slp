using System.Runtime.InteropServices.ComTypes;

/// <summary>Specifies the requested behavior when setting up an advise sink or a caching connection with an object.</summary>
public enum ADVF {

  /// <summary>For data advisory connections (`System.Runtime.InteropServices.ComTypes.IDataObject.DAdvise(System.Runtime.InteropServices.ComTypes.FORMATETC@,System.Runtime.InteropServices.ComTypes.ADVF,System.Runtime.InteropServices.ComTypes.IAdviseSink,System.Int32@)` or `System.Runtime.InteropServices.ComTypes.IConnectionPoint.Advise(System.Object,System.Int32@)`), this flag requests the data object not to send data when it calls `System.Runtime.InteropServices.ComTypes.IAdviseSink.OnDataChange(System.Runtime.InteropServices.ComTypes.FORMATETC@,System.Runtime.InteropServices.ComTypes.STGMEDIUM@)`.</summary>
  ADVF_NODATA,

  /// <summary>Requests that the object not wait for the data or view to change before making an initial call to `System.Runtime.InteropServices.ComTypes.IAdviseSink.OnDataChange(System.Runtime.InteropServices.ComTypes.FORMATETC@,System.Runtime.InteropServices.ComTypes.STGMEDIUM@)` (for data or view advisory connections) or updating the cache (for cache connections).</summary>
  ADVF_PRIMEFIRST,

  /// <summary>Requests that the object make only one change notification or cache update before deleting the connection.</summary>
  ADVF_ONLYONCE,

  /// <summary>Synonym for `System.Runtime.InteropServices.ComTypes.ADVF.ADVFCACHE_FORCEBUILTIN`, which is used more often.</summary>
  ADVFCACHE_NOHANDLER,

  /// <summary>This value is used by DLL object applications and object handlers that perform the drawing of their objects.</summary>
  ADVFCACHE_FORCEBUILTIN,

  /// <summary>For cache connections, this flag updates the cached representation only when the object containing the cache is saved.</summary>
  ADVFCACHE_ONSAVE,

  /// <summary>For data advisory connections, assures accessibility to data.</summary>
  ADVF_DATAONSTOP,
}
