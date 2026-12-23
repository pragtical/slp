using Microsoft.Extensions.Hosting;

/// <summary>Provides information about the hosting environment an application is running in. This type is obsolete and will be removed in a future version. The recommended alternative is Microsoft.Extensions.Hosting.IHostEnvironment.</summary>
public interface IHostingEnvironment {

  /// <summary>Gets or sets the name of the application. This property is automatically set by the host to the assembly containing the application entry point.</summary>
  public string ApplicationName { get; set; }

  /// <summary>Gets or sets an `Microsoft.Extensions.FileProviders.IFileProvider` pointing at `Microsoft.Extensions.Hosting.IHostingEnvironment.ContentRootPath`.</summary>
  public IFileProvider ContentRootFileProvider { get; set; }

  /// <summary>Gets or sets the absolute path to the directory that contains the application content files.</summary>
  public string ContentRootPath { get; set; }

  /// <summary>Gets or sets the name of the environment. The host automatically sets this property to the value of the of the "environment" key as specified in configuration.</summary>
  public string EnvironmentName { get; set; }
}
