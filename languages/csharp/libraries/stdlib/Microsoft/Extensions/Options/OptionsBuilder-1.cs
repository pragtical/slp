using Microsoft.Extensions.Options;

/// <summary>Configures `TOptions` instances.</summary>
public class OptionsBuilder<TOptions> {

  /// <summary>Gets the default name of the `TOptions` instance.</summary>
  public string Name { get; }

  /// <summary>Gets the `Microsoft.Extensions.DependencyInjection.IServiceCollection` for the options being configured.</summary>
  public IServiceCollection Services { get; }

  /// <summary>Creates a new instance of the `Microsoft.Extensions.Options.OptionsBuilder` class.</summary>
  /// <param name="services">The `Microsoft.Extensions.DependencyInjection.IServiceCollection` for the options being configured.</param>
  /// <param name="name">The default name of the `TOptions` instance; if `null`, `Microsoft.Extensions.Options.Options.DefaultName` is used.</param>
  public OptionsBuilder(IServiceCollection services, string name);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Configure(Action<TOptions> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Configure<TDep>(Action<TOptions,TDep> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Configure<TDep1,TDep2>(Action<TOptions,TDep1,TDep2> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Configure<TDep1,TDep2,TDep3>(Action<TOptions,TDep1,TDep2,TDep3> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Configure<TDep1,TDep2,TDep3,TDep4>(Action<TOptions,TDep1,TDep2,TDep3,TDep4> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Configure<TDep1,TDep2,TDep3,TDep4,TDep5>(Action<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5> configureOptions);

  /// <summary>Registers an action used to configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> PostConfigure(Action<TOptions> configureOptions);

  /// <summary>Registers an action used to post configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> PostConfigure<TDep>(Action<TOptions,TDep> configureOptions);

  /// <summary>Registers an action used to post configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> PostConfigure<TDep1,TDep2>(Action<TOptions,TDep1,TDep2> configureOptions);

  /// <summary>Registers an action used to post configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> PostConfigure<TDep1,TDep2,TDep3>(Action<TOptions,TDep1,TDep2,TDep3> configureOptions);

  /// <summary>Registers an action used to post configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> PostConfigure<TDep1,TDep2,TDep3,TDep4>(Action<TOptions,TDep1,TDep2,TDep3,TDep4> configureOptions);

  /// <summary>Registers an action used to post configure a particular type of options.</summary>
  /// <param name="configureOptions">The action used to configure the options.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> PostConfigure<TDep1,TDep2,TDep3,TDep4,TDep5>(Action<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5> configureOptions);

  /// <summary>Registers an `Microsoft.Extensions.Options.IValidateOptions` or `Microsoft.Extensions.Options.IAsyncValidateOptions` implementation for an options type.</summary>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TValidateOptions>();

  /// <summary>Registers a validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate(Func<TOptions,bool> validation);

  /// <summary>Registers a validation action for an options type.</summary>
  /// <param name="validation">The validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate(Func<TOptions,bool> validation, string failureMessage);

  /// <summary>Registers a validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep>(Func<TOptions,TDep,bool> validation);

  /// <summary>Registers a validation action for an options type.</summary>
  /// <param name="validation">The validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep>(Func<TOptions,TDep,bool> validation, string failureMessage);

  /// <summary>Registers a validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2>(Func<TOptions,TDep1,TDep2,bool> validation);

  /// <summary>Registers a validation action for an options type.</summary>
  /// <param name="validation">The validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2>(Func<TOptions,TDep1,TDep2,bool> validation, string failureMessage);

  /// <summary>Registers a validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3>(Func<TOptions,TDep1,TDep2,TDep3,bool> validation);

  /// <summary>Registers a validation action for an options type.</summary>
  /// <param name="validation">The validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3>(Func<TOptions,TDep1,TDep2,TDep3,bool> validation, string failureMessage);

  /// <summary>Registers a validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,bool> validation);

  /// <summary>Registers a validation action for an options type.</summary>
  /// <param name="validation">The validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,bool> validation, string failureMessage);

  /// <summary>Registers a validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4,TDep5>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5,bool> validation);

  /// <summary>Registers a validation action for an options type.</summary>
  /// <param name="validation">The validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4,TDep5>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5,bool> validation, string failureMessage);

  /// <summary>Registers an asynchronous validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate(Func<TOptions,CancellationToken,Task<bool>> validation);

  /// <summary>Registers an asynchronous validation action for an options type.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate(Func<TOptions,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Registers an asynchronous validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep>(Func<TOptions,TDep,CancellationToken,Task<bool>> validation);

  /// <summary>Registers an asynchronous validation action for an options type.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep>(Func<TOptions,TDep,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Registers an asynchronous validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2>(Func<TOptions,TDep1,TDep2,CancellationToken,Task<bool>> validation);

  /// <summary>Registers an asynchronous validation action for an options type.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2>(Func<TOptions,TDep1,TDep2,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Registers an asynchronous validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3>(Func<TOptions,TDep1,TDep2,TDep3,CancellationToken,Task<bool>> validation);

  /// <summary>Registers an asynchronous validation action for an options type.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3>(Func<TOptions,TDep1,TDep2,TDep3,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Registers an asynchronous validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,CancellationToken,Task<bool>> validation);

  /// <summary>Registers an asynchronous validation action for an options type.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,CancellationToken,Task<bool>> validation, string failureMessage);

  /// <summary>Registers an asynchronous validation action for an options type using a default failure message.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4,TDep5>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5,CancellationToken,Task<bool>> validation);

  /// <summary>Registers an asynchronous validation action for an options type.</summary>
  /// <param name="validation">The asynchronous validation function.</param>
  /// <param name="failureMessage">The failure message to use when validation fails.</param>
  /// <returns>The current `Microsoft.Extensions.Options.OptionsBuilder`.</returns>
  public OptionsBuilder<TOptions> Validate<TDep1,TDep2,TDep3,TDep4,TDep5>(Func<TOptions,TDep1,TDep2,TDep3,TDep4,TDep5,CancellationToken,Task<bool>> validation, string failureMessage);
}
