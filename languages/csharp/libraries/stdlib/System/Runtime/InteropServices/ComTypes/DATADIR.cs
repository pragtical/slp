using System.Runtime.InteropServices.ComTypes;

/// <summary>Specifies the direction of the data flow in the `dwDirection` parameter of the `System.Runtime.InteropServices.ComTypes.IDataObject.EnumFormatEtc(System.Runtime.InteropServices.ComTypes.DATADIR)` method. This determines the formats that the resulting enumerator can enumerate.</summary>
public enum DATADIR {

  /// <summary>Requests that `System.Runtime.InteropServices.ComTypes.IDataObject.EnumFormatEtc(System.Runtime.InteropServices.ComTypes.DATADIR)` supply an enumerator for the formats that can be specified in `System.Runtime.InteropServices.ComTypes.IDataObject.GetData(System.Runtime.InteropServices.ComTypes.FORMATETC@,System.Runtime.InteropServices.ComTypes.STGMEDIUM@)`.</summary>
  DATADIR_GET,

  /// <summary>Requests that `System.Runtime.InteropServices.ComTypes.IDataObject.EnumFormatEtc(System.Runtime.InteropServices.ComTypes.DATADIR)` supply an enumerator for the formats that can be specified in `System.Runtime.InteropServices.ComTypes.IDataObject.SetData(System.Runtime.InteropServices.ComTypes.FORMATETC@,System.Runtime.InteropServices.ComTypes.STGMEDIUM@,System.Boolean)`.</summary>
  DATADIR_SET,
}
